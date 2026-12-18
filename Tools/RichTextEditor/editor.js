import 'core-js/es/array/find-last'
import { Editor, combineTransactionSteps, getChangedRanges, getMarkRange } from '@tiptap/core'
import { isHistoryTransaction, undoDepth } from '@tiptap/pm/history'
import { DOMParser as ProseMirrorDOMParser } from '@tiptap/pm/model'
import { TextSelection } from '@tiptap/pm/state'
import { StarterKit } from '@tiptap/starter-kit'
import { Highlight } from '@tiptap/extension-highlight'
import { Image } from '@tiptap/extension-image'
import { TaskList, TaskItem } from '@tiptap/extension-list'
import { TextAlign } from '@tiptap/extension-text-align'
import { Placeholder } from '@tiptap/extensions'

const root = document.querySelector('#editor')
const marks = { bold: 'bold', italic: 'italic', underline: 'underline', strikethrough: 'strike', highlight: 'highlight' }
const headings = { h1: 1, h2: 2, h3: 3 }
const aligns = { leftAlign: 'left', centerAlign: 'center', rightAlign: 'right', justify: 'justify' }
const caret = document.createElement('div')
caret.id = 'caret'
document.body.append(caret)
let editor, linkSession, revision, options, previousState, caretFrame

function refreshCaret() {
  cancelAnimationFrame(caretFrame)
  caretFrame = requestAnimationFrame(() => {
    const visible = editor?.isEditable && editor.isFocused && editor.state.selection.empty && !editor.view.composing
    document.body.toggleAttribute('data-caret', !!visible)
    if (visible) {
      const rect = editor.view.coordsAtPos(editor.state.selection.head)
      caret.style.left = Math.min(rect.left + 2, document.documentElement.clientWidth - 2) + 'px'
      caret.style.top = (rect.top + rect.bottom - 20) / 2 + 'px'
    }
  })
}
for (const event of ['compositionstart', 'compositionend']) root.addEventListener(event, refreshCaret)
window.addEventListener('scroll', refreshCaret, { passive: true })
window.addEventListener('resize', refreshCaret)
const post = (type, data) => window.webkit.messageHandlers.richText.postMessage({ type, revision, ...data })

function publish() {
  refreshCaret()
  if (!editor || !options.input) return
  const active = Object.entries(marks).filter(([, mark]) => editor.isActive(mark)).map(([id]) => id)
  for (const [id, level] of Object.entries(headings)) if (editor.isActive('heading', { level })) active.push(id)
  for (const [id, align] of Object.entries(aligns)) {
    if (editor.isActive({ textAlign: align }) || (align === 'left' && editor.isActive({ textAlign: null }))) active.push(id)
  }
  for (const [id, node] of Object.entries({ indent: 'blockquote', link: 'link', bulletList: 'bulletList', numberList: 'orderedList' })) {
    if (editor.isActive(node)) active.push(id)
  }
  const state = { active, enabled: editor.isEditable, focused: editor.isFocused, canUndo: editor.can().undo(), canRedo: editor.can().redo() }
  const serialized = JSON.stringify(state)
  if (previousState !== serialized) {
    previousState = serialized
    post('state', state)
  }
}

function content(changed) {
  const doc = editor.state.doc
  const html = editor.getHTML()
  let hasNonTextContent = false
  doc.descendants(node => {
    if (node.type.name === 'horizontalRule' || node.type.name === 'image') hasNonTextContent = true
    return !hasNonTextContent
  })
  post('content', {
    count: doc.textBetween(0, doc.content.size, '', ' ').length,
    empty: editor.isEmpty,
    blank: !hasNonTextContent && !doc.textContent.trim(),
    documentHTML: html,
    ...(changed && { html }),
  })
}

function inspectImageHTML(html) {
  const template = document.createElement('template')
  template.innerHTML = html
  const images = template.content.querySelectorAll('img, picture, svg')
  for (const image of images) image.remove()
  return { hasImages: images.length > 0, template }
}

function hasOnlyImageFileData(data) {
  const files = Array.from(data.files)
  if (!files.length || files.some(file => !file.type.startsWith('image/'))) return false

  const text = data.getData('text/plain').trim()
  const fileNames = new Set(files.map(file => file.name))
  return !text || text === data.getData('text/uri-list').trim() ||
    text.split(/\r?\n/).every(line => fileNames.has(line))
}

function readImageTransfer(view, data) {
  if (!data) return null
  const { hasImages, template } = inspectImageHTML(data.getData('text/html'))
  if (!hasImages && !hasOnlyImageFileData(data)) return null

  // Clipboard metadata such as <style> is not part of the editable document.
  const { content } = ProseMirrorDOMParser.fromSchema(view.state.schema).parseSlice(template.content)
  let hasRule = false
  content.descendants(node => {
    if (node.type.name === 'horizontalRule') hasRule = true
  })
  // Use visible HTML text to preserve authored URLs and omit image URLs from clipboard fallbacks.
  const text = content.textBetween(0, content.size, '\n',
    node => node.type.name === 'hardBreak' ? '\n' : '')
  const hasText = !!text.trim()
  return { text, hasText, hasContent: hasRule || hasText }
}

function imageFreeEditorProps() {
  let pendingTransfer = null

  function handleTransfer(view, event, data) {
    pendingTransfer = null
    if (!view.editable) return false
    const input = readImageTransfer(view, data)
    if (!input) return false

    const pasteIntoCode = event.type === 'paste' && view.state.selection.$from.parent.type.spec.code
    if (input.hasContent && !pasteIntoCode) {
      const transfer = { ...input, usedPlainText: false }
      pendingTransfer = transfer
      // ProseMirror reads the clipboard synchronously in the same paste or drop event.
      queueMicrotask(() => {
        if (pendingTransfer === transfer) pendingTransfer = null
      })
      return false
    }

    event.preventDefault()
    // Pasting HTML into a code block can otherwise turn paragraphs into separate document nodes.
    if (pasteIntoCode && input.hasText) {
      view.dispatch(view.state.tr.insertText(input.text)
        .setMeta('paste', true).setMeta('uiEvent', 'paste').scrollIntoView())
    }
    return true
  }

  function finishTransfer() {
    const skip = pendingTransfer?.usedPlainText === true && !pendingTransfer.hasText
    pendingTransfer = null
    return skip
  }

  return {
    handleDOMEvents: {
      paste: (view, event) => handleTransfer(view, event, event.clipboardData),
      drop: (view, event) => handleTransfer(view, event, event.dataTransfer),
    },
    transformPastedHTML: html => inspectImageHTML(html).template.innerHTML,
    transformPastedText: text => {
      if (!pendingTransfer) return text
      pendingTransfer.usedPlainText = true
      // A rule has no plain-text form. Let ProseMirror parse before discarding the operation.
      return pendingTransfer.hasText ? pendingTransfer.text : text
    },
    handlePaste: finishTransfer,
    handleDrop: finishTransfer,
  }
}

function configure(value) {
  const placeholderChanged = options?.placeholder !== value.placeholder
  options = value
  document.documentElement.style.setProperty('--rich-text-font', value.fontFamily || 'Pretendard')
  document.body.dataset.mode = value.input ? 'input' : 'view'
  document.body.toggleAttribute('data-disabled', value.input && !value.enabled)
  if (!editor) return
  if (editor.isEditable !== value.enabled) {
    if (!value.enabled) { linkSession = null; editor.commands.blur() }
    editor.setEditable(value.enabled, false)
  }
  if (placeholderChanged) editor.view.dispatch(editor.state.tr)
  publish()
}

function open(value) {
  editor?.destroy()
  root.replaceChildren()
  editor = null
  revision = value.revision
  linkSession = null
  previousState = null
  configure(value)
  const allowsImages = value.allowsImages !== false
  editor = new Editor({
    element: root,
    content: allowsImages ? value.html : inspectImageHTML(value.html).template.innerHTML,
    editable: value.enabled,
    parseOptions: { preserveWhitespace: true },
    ...(!allowsImages && { editorProps: imageFreeEditorProps() }),
    extensions: [
      StarterKit.configure({ heading: { levels: [1, 2, 3] }, trailingNode: false,
        link: { openOnClick: false, autolink: value.input, linkOnPaste: value.input } }),
      TextAlign.configure({ types: ['paragraph', 'heading'] }), Highlight,
      ...(allowsImages ? [Image] : []), TaskList,
      TaskItem.configure({ nested: true }),
      Placeholder.configure({ placeholder: () => options.placeholder, showOnlyWhenEditable: false }),
    ],
    onUpdate: () => content(true),
    onTransaction: ({ transaction, appendedTransactions }) => {
      if (linkSession) mapLinkSession([transaction, ...appendedTransactions])
      publish()
    },
    onFocus: publish, onBlur: publish,
  })
  content(false)
  publish()
  measure()
}

function format(id) {
  if (!editor?.isEditable) return
  const chain = editor.chain().focus()
  if (id in marks) return chain.toggleMark(marks[id]).run()
  if (id in headings) return chain.toggleHeading({ level: headings[id] }).run()
  if (id in aligns) return chain.setTextAlign(aligns[id]).run()
  switch (id) {
    case 'indent': return chain.toggleBlockquote().run()
    case 'bulletList': return chain.toggleBulletList().run()
    case 'numberList': return chain.toggleOrderedList().run()
    case 'undo': return chain.undo().run()
    case 'redo': return chain.redo().run()
  }
}

// Prefill only when every inline node in the selection has the same href.
function selectedHref(doc, selection) {
  let href
  doc.nodesBetween(selection.from, selection.to, node => {
    if (!node.isInline) return
    const value = editor.schema.marks.link.isInSet(node.marks)?.attrs.href ?? ''
    if (href === undefined) href = value
    else if (href !== value) href = ''
  })
  return href ?? ''
}

function editedBodySelection(transactions, change) {
  const { doc, selection } = editor.state
  if (!editor.view.hasFocus()) return false
  if (!change) {
    return transactions.some(tr => tr.selectionSet) && !selection.eq(linkSession.selection.resolve(doc))
  }
  if (!selection.empty) return false
  const previous = linkSession.selection.resolve(change.before)
  if (previous.empty) {
    // Insertion separates the two sides of the caret. Deletion removes at least one side.
    const left = change.mapping.mapResult(previous.from, -1)
    const right = change.mapping.mapResult(previous.from, 1)
    return left.pos !== right.pos || left.deleted || right.deleted
  }
  // Typing or pasting over selected text makes the resulting caret the new target.
  return getChangedRanges(change).some(({ oldRange }) =>
    oldRange.from < previous.to && previous.from < oldRange.to && oldRange.from < oldRange.to)
}

function linkExtent(target, doc) {
  const range = target.range.resolve(doc)
  const link = getMarkRange(range.$from, editor.schema.marks.link)
  return link && link.to >= range.to ? link : range
}

function sameLinkTarget(previous, next, change) {
  if (!previous.targetAvailable || !previous.href || previous.href !== next.href) return false
  const { doc } = editor.state
  // Compare the entire link across the edit, even when only a few characters were selected.
  const before = linkExtent(previous, change?.before ?? doc)
  const after = linkExtent(next, doc)
  const from = change ? change.mapping.map(before.from, -1) : before.from
  const to = change ? change.mapping.map(before.to, 1) : before.to
  return from === after.from && to === after.to
}

// Remember only edits made at the active link target. ProseMirror owns the undo groups and selection.
function bodyHistoryCheckpoint(change, isHistory, bodyEdited) {
  const { bodyHistory, selection, storedMarks } = linkSession
  const { groups, depth: previousDepth } = bodyHistory
  const depth = undoDepth(editor.state)
  bodyHistory.depth = depth
  if (isHistory) {
    const checkpoint = depth < previousDepth ? groups[previousDepth]?.before : groups[depth]?.after
    return checkpoint && editor.state.doc.eq(checkpoint.doc) ? checkpoint : null
  }
  // A new group discards the redo branch. History may also have trimmed its oldest groups.
  if (depth < previousDepth) groups.splice(0, previousDepth + 1 - depth)
  if (depth !== previousDepth) groups.length = Math.min(groups.length, depth)
  if (bodyEdited && depth > 0) {
    const before = groups[depth]?.before ?? { doc: change.before, selection, storedMarks }
    const state = editor.state
    groups[depth] = { before, after: { doc: state.doc, selection: state.selection.getBookmark(), storedMarks: state.storedMarks } }
  }
  return null
}

function mapLinkSession(transactions) {
  const changes = transactions.filter(tr => tr.docChanged)
  const history = transactions.some(isHistoryTransaction)
  const { doc, selection: bodySelection, storedMarks } = editor.state
  const change = changes.length > 1 ? combineTransactionSteps(changes[0].before, changes) : changes[0]
  const bodyEdited = !history && editedBodySelection(transactions, change)
  const checkpoint = change && bodyHistoryCheckpoint(change, history, bodyEdited)
  if (bodyEdited || checkpoint) {
    const marks = checkpoint && bodySelection.eq(checkpoint.selection.resolve(doc)) ? checkpoint.storedMarks : storedMarks
    const next = captureLinkTarget(linkSession.id, marks)
    const targetChanged = !sameLinkTarget(linkSession, next, change)
    // An explicit move starts tracking the newly chosen target's own edits.
    if (change) next.bodyHistory = linkSession.bodyHistory
    linkSession = next
    if (marks !== storedMarks) editor.view.dispatch(editor.state.tr.setStoredMarks(marks))
    post('linkTarget', { id: next.id, available: true, href: next.href, targetChanged })
    return
  }
  if (!changes.length) {
    // Keyboard shortcuts and toolbar commands both change the caret's stored marks.
    if (transactions.some(tr => tr.storedMarksSet) && linkSession.targetAvailable &&
        bodySelection.empty && bodySelection.eq(linkSession.selection.resolve(doc))) {
      linkSession.storedMarks = storedMarks
    }
    return
  }
  const { selection, range, origin, recovery } = linkSession
  const restored = history && [origin, recovery].find(snapshot => snapshot && doc.eq(snapshot.doc))
  if (restored) {
    // Mapping a deleted boundary back through history can skip the reinserted text.
    linkSession.selection = restored.selection
    linkSession.range = restored.range
    // The next toolbar action must use the recovered caret and its typing marks.
    editor.view.dispatch(editor.state.tr.setSelection(restored.selection.resolve(doc)).setStoredMarks(linkSession.storedMarks))
  } else {
    for (const { mapping } of changes) {
      linkSession.selection = linkSession.selection.map(mapping)
      if (range) linkSession.range = linkSession.range.map(mapping)
    }
  }
  if (!range) return
  const target = linkSession.range.resolve(doc)
  const available = !target.empty && (!linkSession.href || selectedHref(doc, target) === linkSession.href)
  if (available !== linkSession.targetAvailable) {
    linkSession.recovery = available ? null : { doc: changes[0].before, selection, range }
    linkSession.targetAvailable = available
    post('linkTarget', { id: linkSession.id, available })
  }
}

function captureLinkTarget(id, storedMarks = editor.state.storedMarks) {
  const { selection, doc } = editor.state
  const { $from } = selection
  const mark = editor.schema.marks.link.isInSet(storedMarks ?? $from.marks())
  const bookmark = selection.getBookmark()
  let range = selection.empty ? null : bookmark
  if (selection.empty && mark) {
    // At a boundary, resolve inside the link whose URL the field will display.
    const inside = mark.isInSet($from.nodeBefore?.marks ?? []) ? doc.resolve($from.pos - 1) : $from
    const extent = getMarkRange(inside, mark.type, mark.attrs)
    if (extent) range = TextSelection.create(doc, extent.from, extent.to).getBookmark()
  }
  const href = selection.empty ? (range ? mark.attrs.href : '') : selectedHref(doc, selection)
  const origin = { doc, selection: bookmark, range }
  const bodyHistory = { depth: undoDepth(editor.state), groups: [] }
  return { id, selection: bookmark, storedMarks, range, href, targetAvailable: true, origin, recovery: null, bodyHistory }
}

function prepareLink(id) {
  if (!editor.isEditable) return
  // The native URL field takes focus, so capture the body selection before WebKit blurs.
  linkSession = captureLinkTarget(id)
  editor.view.dom.blur()
  post('link', { id, href: linkSession.href })
}

function selectLinkTarget({ tr }) {
  const target = (linkSession.range ?? linkSession.selection).resolve(tr.doc)
  tr.setSelection(target)
  if (target.empty) tr.setStoredMarks(linkSession.storedMarks)
  return true
}

// null means the draft cannot be applied. An empty string removes an existing link.
function linkHref(draft) {
  if (!linkSession || !editor.isEditable) return null
  const text = draft.trim()
  if (!text) return linkSession.href ? '' : null
  if (text === linkSession.href) return linkSession.href
  let href = text
  const canSetLink = url => editor.can().chain().command(selectLinkTarget).setLink({ href: url }).run()
  const hasScheme = /^[a-z][a-z\d+.-]*:/i.test(text)
  const relative = /^(?:[/?#]|\.{1,2}\/)/.test(text)
  const hostWithPort = /^[^\s/:?#]+:\d+(?:[/?#]|$)/.test(text)
  if (!relative && (!hasScheme || (hostWithPort && !canSetLink(text)))) {
    href = 'https://' + text
  }
  return canSetLink(href) ? href : null
}

function finishLink(draft) {
  if (!linkSession || !editor.isEditable) return false
  const { doc, schema } = editor.state
  const { storedMarks, range, targetAvailable } = linkSession
  const selection = linkSession.selection.resolve(doc)
  const href = draft === null ? null : linkHref(draft)
  if (draft !== null && (href === null || !targetAvailable)) return false
  if (draft === null || href === linkSession.href) {
    const marks = storedMarks && !targetAvailable ? schema.marks.link.removeFromSet(storedMarks) : storedMarks
    editor.view.dispatch(editor.state.tr.setSelection(selection).setStoredMarks(marks))
    linkSession = null
    return true
  }

  let chain = editor.chain().command(selectLinkTarget)
  if (href === '') {
    chain = chain.unsetLink()
  } else if (!range) {
    const marks = schema.marks.link.create({ href }).addToSet(storedMarks ?? selection.$from.marks())
    chain = chain.insertContent(schema.text(draft.trim(), marks).toJSON())
  } else {
    chain = chain.setLink({ href })
  }
  if (range && selection.empty) {
    // Restoring the caret clears stored marks. Update only the link in its saved typing style.
    const oldLink = storedMarks && schema.marks.link.isInSet(storedMarks)
    let marks = storedMarks
    if (oldLink) {
      marks = oldLink.removeFromSet(storedMarks)
      if (href) marks = schema.marks.link.create({ ...oldLink.attrs, href }).addToSet(marks)
    }
    chain = chain.setTextSelection(selection.from).command(({ tr }) => { tr.setStoredMarks(marks); return true })
  }
  const applied = chain.run()
  if (applied) linkSession = null
  return applied
}

function measure() {
  if (editor && !options.input) post('height', { height: Math.ceil(root.getBoundingClientRect().height) })
}
new ResizeObserver(measure).observe(root)
root.addEventListener('click', event => {
  const link = event.target.closest('a[href]')
  if (link) {
    event.preventDefault()
    if (!options.input) post('openURL', { url: link.getAttribute('href') })
  }
}, true)
window.sdgRichText = { open, configure, format, prepareLink, finishLink,
  isLinkDraftValid: draft => linkHref(draft) !== null,
  endEditing: () => { if (linkSession) finishLink(null); editor.view.dom.blur() },
  focus: () => editor.view.focus(),
  html: () => editor.getHTML() }
