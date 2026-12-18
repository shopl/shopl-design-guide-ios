import { build } from 'esbuild'
import { createHash } from 'node:crypto'
import { mkdir, readFile, readdir, writeFile } from 'node:fs/promises'
import { dirname, join } from 'node:path'
import { fileURLToPath } from 'node:url'

const root = dirname(fileURLToPath(import.meta.url))
const resources = join(root, '../../Sources/ShoplDesignGuide/Resources')
const out = join(resources, 'RichText')
const result = await build({
  absWorkingDir: root, entryPoints: ['editor.js'], bundle: true, write: false,
  minify: true, legalComments: 'none', metafile: true, target: 'safari16',
})
const script = result.outputFiles[0].text.replace(/<\/script/gi, '<\\/script')
const hash = createHash('sha256').update(script).digest('base64')
// Use the same color space, components and opacity as the SDG iOS assets.
const colorAssets = {
  neutral250: 'Neutral/Neutral250',
  neutral300: 'Neutral/Neutral300',
  neutral350: 'Neutral/Neutral350',
  neutral500: 'Neutral/Neutral500',
  neutral700: 'Neutral/Neutral700',
  primary300: 'Brand/Primary300',
  sdgYellow_10: 'Point/SDGYellow-10',
}

async function colorDeclaration([name, asset]) {
  const file = join(resources, 'Assets/Colors.xcassets', asset + '.colorset', 'Contents.json')
  const { colors } = JSON.parse(await readFile(file, 'utf8'))
  const { color } = colors.find(entry => entry.idiom === 'universal' && !entry.appearances)
  const channels = ['red', 'green', 'blue'].map(key => {
    const value = color.components[key]
    return value.startsWith('0x') ? Number(value) / 255 : Number(value)
  })
  return `  --${name}: color(${color['color-space']} ${channels.join(' ')} / ${color.components.alpha});`
}

const declarations = await Promise.all(Object.entries(colorAssets).map(colorDeclaration))
const styles = await readFile(join(root, 'editor.css'), 'utf8')
const css = `:root {\n${declarations.join('\n')}\n}\n${styles}`
const html = `<!doctype html><html><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; script-src 'sha256-${hash}'; style-src 'unsafe-inline'; img-src https: data:; font-src 'self' file:; base-uri 'none'; form-action 'none'">
<style>${css}</style></head><body><main id="editor"></main><script>${script}</script></body></html>`

const licenses = new Set()
for (const file of Object.keys(result.metafile.inputs)) {
  const match = file.match(/^(.*node_modules\/(?:@[^/]+\/)?[^/]+)\//)
  if (match) licenses.add(match[1])
}
const notices = []
for (const dep of [...licenses].sort()) {
  const dir = join(root, dep)
  const pkg = JSON.parse(await readFile(join(dir, 'package.json'), 'utf8'))
  const files = await readdir(dir)
  const license = files.find(name => /^licen[cs]e(?:\.md|\.txt|-mit)?$/i.test(name))
  if (!license) throw new Error('Missing license for ' + pkg.name)
  notices.push(pkg.name + '@' + pkg.version + '\n' + await readFile(join(dir, license), 'utf8'))
}
await mkdir(out, { recursive: true })
await writeFile(join(out, 'SDGRichText.html'), html)
await writeFile(join(out, 'SDGRichTextNotices.txt'), notices.join('\n\n'))
