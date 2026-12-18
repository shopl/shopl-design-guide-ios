import SwiftUI
import WebKit

/// 한 문서의 편집 수명 동안 호출 화면이 보유하고 Input과 Toolbar에 함께 전달하는 모델입니다.
@MainActor
public final class SDGRichTextEditorModel: ObservableObject {
  /// 편집 엔진이 같은 문서 상태에서 계산한 저장용 값입니다.
  public struct Document: Equatable, Sendable {
    /// 지원 서식을 포함해 편집 엔진이 직렬화한 HTML입니다.
    public let html: String
    /// HTML 태그와 문단 구분을 제외한 UTF-16 길이입니다.
    public let count: Int
    /// 공백과 줄바꿈만 있고 구분선·이미지 등의 본문이 없는 경우 참입니다.
    public let isBlank: Bool
  }

  /// 첫 문서를 읽은 뒤 제공되며 문서가 바뀔 때 한 번에 갱신됩니다.
  @Published public private(set) var document: Document?

  /// 초기 HTML 또는 마지막 편집 결과입니다. 선택이나 포커스만 바뀌면 변경되지 않습니다.
  @Published public private(set) var html: String
  /// HTML 태그와 문단 구분을 제외한 UTF-16 길이입니다. 본문 내 줄바꿈·이미지·구분선은 각각 1입니다.
  @Published public private(set) var count = 0
  /// Tiptap 문서가 비어 있는지 나타냅니다.
  @Published public private(set) var isEmpty = true
  /// 본문이 키보드 포커스를 가진 동안 참입니다.
  @Published public private(set) var isFocused = false
  /// Figma의 Show Link Input입니다. 링크 입력란으로 포커스가 이동해도 유지합니다.
  @Published public private(set) var showLinkInput = false
  /// 키보드 위 Toolbar가 편집 중인지 판단할 때 사용합니다.
  public var isEditing: Bool { isFocused || linkFocusTransition != nil || showLinkInput }

  @Published private(set) var actions = Set<String>()
  @Published private(set) var canUndo = false
  @Published private(set) var canRedo = false
  @Published private(set) var ready = false
  private enum LinkFocusTransition { case opening, returningToInput }
  @Published private var linkFocusTransition: LinkFocusTransition?
  @Published private var targetHref = ""
  @Published private var editedLinkDraft: String?
  var linkDraft: String {
    get { editedLinkDraft ?? targetHref }
    set {
      guard showLinkInput, newValue != linkDraft else { return }
      editedLinkDraft = newValue
      validateLinkDraft()
    }
  }
  @Published private var validLinkDraft = false
  @Published private var linkTargetAvailable = false
  var canApplyLink: Bool { validLinkDraft && linkTargetAvailable }
  private var linkSessionID = 0
  private var linkValidationID = 0
  @Published var measuredHeight: CGFloat = 0
  var openURL: ((URL) -> Void)?
  private(set) var enabled = true
  private var input = true
  private var placeholder = ""
  private var fontFamily = SDG.Font.asset(weight: .regular).family
  private let allowsImages: Bool
  private let showsKeyboardNavigationBar: Bool
  private var surface: WKWebView?
  private var loaded = false
  private var revision = 0
  private lazy var delegate = RichTextWebDelegate(editor: self)

  /// - Parameter initialHTML: 편집을 시작할 HTML입니다. 빈 문자열은 새 문서를 엽니다.
  public convenience init(initialHTML: String = "") {
    self.init(initialHTML: initialHTML, showsKeyboardNavigationBar: true)
  }

  /// - Parameters:
  ///   - initialHTML: 편집을 시작할 HTML입니다. 빈 문자열은 새 문서를 엽니다.
  ///   - allowsImages: false이면 이미지를 불러오거나 삽입하지 않습니다. 이미지 단독 입력은 문서와 선택을 유지합니다.
  public convenience init(initialHTML: String = "", allowsImages: Bool) {
    self.init(
      initialHTML: initialHTML,
      allowsImages: allowsImages,
      showsKeyboardNavigationBar: true
    )
  }

  /// - Parameters:
  ///   - initialHTML: 편집을 시작할 HTML입니다. 빈 문자열은 새 문서를 엽니다.
  ///   - allowsImages: false이면 이미지를 불러오거나 삽입하지 않습니다.
  ///   - showsKeyboardNavigationBar: iOS 키보드 위의 이전·다음·완료 입력 보조 바를 표시합니다.
  ///     false는 다른 키보드 닫기 동작을 제공하는 화면에서 사용합니다.
  ///     서식 툴바와 URL 입력에는 영향을 주지 않습니다.
  public init(
    initialHTML: String = "",
    allowsImages: Bool = true,
    showsKeyboardNavigationBar: Bool
  ) {
    html = initialHTML
    self.allowsImages = allowsImages
    self.showsKeyboardNavigationBar = showsKeyboardNavigationBar
  }

  /// 문서를 교체하고 이전 선택·링크 입력·실행 이력을 초기화합니다.
  /// - Parameter html: 새로 열 문서의 HTML입니다.
  public func setHTML(_ html: String) {
    self.html = html
    document = nil
    revision += 1
    ready = false
    count = 0
    isEmpty = true
    isFocused = false
    resetLink()
    actions = []
    canUndo = false
    canRedo = false
    openDocument()
  }

  /// 저장 시점의 HTML을 조회합니다. 로드 전에는 초기 문서를, WebKit 조회 실패 시에는 오류를 전달합니다.
  /// 로드 후에는 Tiptap이 문서를 HTML로 다시 변환합니다.
  /// 본문을 수정하지 않아도 임의의 글자 색상이나 표처럼 지원하지 않는 서식은 반환값에서 빠질 수 있습니다.
  public func documentHTML() async throws -> String {
    guard ready, let surface else { return html }
    let current = revision
    let value = try await surface.callAsyncJavaScript("return window.sdgRichText.html()", arguments: [:], in: nil, contentWorld: .page)
    guard current == revision else { throw CancellationError() }
    guard let result = value as? String else { throw CocoaError(.coderReadCorrupt) }
    return result
  }

  /// 링크 입력란을 열 때 선택 전체에 같은 링크가 있으면 그 URL을 채웁니다.
  /// 본문에서 대상을 바꾸면 새 대상의 주소를 표시하고, 사용자가 작성 중인 URL이 있으면 그 값을 유지합니다.
  /// 주소를 지운 상태는 같은 링크 안에서만 유지됩니다. 주소가 같아도 다른 링크로 옮기면 그 링크의 주소를 표시합니다.
  /// 링크 안의 커서에서 문구를 고치면 추가한 글자까지 포함한 링크 전체에 주소 변경·해제를 적용합니다.
  /// 본문에서 선택한 텍스트를 교체하거나 새 문단을 만들면 입력 직후의 커서를 새 대상으로 사용합니다.
  /// 확인·취소 후 본문의 마지막 선택을 복원합니다. 그 커서에서 바꾼 입력 서식은 다음 입력에도 적용됩니다.
  /// 링크 입력 중 본문 편집을 Undo·Redo하면 복원된 선택에 주소 변경·해제를 적용합니다.
  /// Undo로 대상을 지우면 확인 버튼이 비활성화됩니다. Redo로 원래 문서가 복원되면 선택과 입력 서식도 복원됩니다.
  /// - Parameter visible: Show Link Input의 표시 여부입니다.
  public func setShowLinkInput(_ visible: Bool) {
    if visible {
      guard ready, enabled, !showLinkInput, linkFocusTransition == nil else { return }
      linkSessionID += 1
      let session = linkSessionID
      linkFocusTransition = .opening
      send("prepareLink", value: session) { [weak self] result in
        guard let self, self.linkSessionID == session, case .failure = result else { return }
        self.linkFocusTransition = nil
      }
    } else if showLinkInput || linkFocusTransition == .opening {
      finishLink(apply: false)
    }
  }

  /// 편집 화면을 닫을 때 링크 초안을 버리고 본문과 URL 입력란의 키보드를 닫습니다.
  public func endEditing() {
    linkSessionID += 1
    if isEditing { surface?.window?.endEditing(true) }
    resetLink()
    isFocused = false
    if ready { send("endEditing") }
  }

  private func validateLinkDraft() {
    let session = linkSessionID
    linkValidationID += 1
    let validation = linkValidationID
    guard let draft = editedLinkDraft else {
      validLinkDraft = !targetHref.isEmpty
      return
    }
    validLinkDraft = false
    send("isLinkDraftValid", value: draft) { [weak self] result in
      guard let self, self.linkSessionID == session, self.showLinkInput, self.linkValidationID == validation else { return }
      self.validLinkDraft = (try? result.get() as? Bool) == true
    }
  }

  func format(_ id: String) { send("format", value: id) }

  func finishLink(apply: Bool) {
    let current = revision
    let session = linkSessionID
    // 확인해도 직접 편집한 값이 없으면 문서에는 쓸 내용이 없습니다.
    let draft = apply ? editedLinkDraft : nil
    send("finishLink", value: draft as Any? ?? NSNull()) { [weak self] result in
      guard let self, self.revision == current, self.linkSessionID == session else { return }
      guard !apply || (try? result.get() as? Bool) == true else { return }
      // URL 입력란을 제거하면 해당 필드가 포커스를 반납합니다. 이미 본문에 열린 키보드는 유지합니다.
      self.resetLink(transition: .returningToInput)
      // URL 필드가 닫힌 뒤, 복원한 선택 영역에서 본문 키보드를 다시 엽니다.
      DispatchQueue.main.async { [weak self] in
        guard let self, self.revision == current, self.linkSessionID == session else { return }
        guard self.enabled, let surface = self.surface, surface.window != nil else {
          self.linkFocusTransition = nil
          return
        }
        surface.becomeFirstResponder()
        self.send("focus") { [weak self] _ in
          guard let self, self.revision == current, self.linkSessionID == session else { return }
          self.linkFocusTransition = nil
        }
      }
    }
  }

  private func resetLink(transition: LinkFocusTransition? = nil) {
    linkFocusTransition = transition
    showLinkInput = false
    validLinkDraft = false
    linkTargetAvailable = false
    editedLinkDraft = nil
    targetHref = ""
  }

  private var options: [String: Any] {
    ["input": input, "enabled": enabled, "placeholder": placeholder, "fontFamily": fontFamily,
     "allowsImages": allowsImages]
  }

  func configure(input: Bool, enabled: Bool, placeholder: String) {
    let fontFamily = SDG.Font.asset(weight: .regular).family
    guard self.input != input || self.enabled != enabled ||
            self.placeholder != placeholder || self.fontFamily != fontFamily else { return }
    self.input = input
    self.enabled = enabled
    self.placeholder = placeholder
    self.fontFamily = fontFamily
    if loaded { send("configure", value: options) }
  }

  func webView() -> WKWebView {
    if let surface { return surface }
    let config = WKWebViewConfiguration()
    config.websiteDataStore = .nonPersistent()
    config.userContentController.add(delegate, name: "richText")
    let view: WKWebView = if showsKeyboardNavigationBar {
      WKWebView(frame: .zero, configuration: config)
    } else {
      RichTextWebViewWithoutNavigationBar(frame: .zero, configuration: config)
    }
    view.navigationDelegate = delegate
    view.isOpaque = false
    view.backgroundColor = .clear
    view.scrollView.backgroundColor = .clear
    view.scrollView.contentInsetAdjustmentBehavior = .never
    view.scrollView.isScrollEnabled = input
    surface = view
    if let url = RichTextResources.bundle.url(forResource: "SDGRichText", withExtension: "html") {
      delegate.page = url
      view.loadFileURL(url, allowingReadAccessTo: RichTextResources.bundle.bundleURL)
    }
    return view
  }

  func didLoad() { loaded = true; openDocument() }

  func restart() {
    loaded = false
    setHTML(html)
    if let page = delegate.page {
      surface?.loadFileURL(page, allowingReadAccessTo: RichTextResources.bundle.bundleURL)
    }
  }

  private func openDocument() {
    guard loaded else { return }
    var document = options
    document["html"] = html
    document["revision"] = revision
    send("open", value: document)
  }

  private func send(_ command: String, value: Any = NSNull(),
                    completion: (@MainActor @Sendable (Result<Any, Error>) -> Void)? = nil) {
    surface?.callAsyncJavaScript("return window.sdgRichText[command](value)",
      arguments: ["command": command, "value": value], in: nil, in: .page,
      completionHandler: completion)
  }

  func receive(_ message: [String: Any]) {
    guard message["revision"] as? Int == revision else { return }
    switch message["type"] as? String {
    case "content":
      if let newHTML = message["html"] as? String, newHTML != html {
        html = newHTML
        if showLinkInput { validateLinkDraft() }
      }
      if let length = message["count"] as? Int, length != count { count = length }
      if let empty = message["empty"] as? Bool, empty != isEmpty { isEmpty = empty }
      if let html = message["documentHTML"] as? String,
         let count = message["count"] as? Int,
         let blank = message["blank"] as? Bool {
        let snapshot = Document(html: html, count: count, isBlank: blank)
        if snapshot != document { document = snapshot }
      }
      if !ready { ready = true }
    case "state":
      actions = Set(message["active"] as? [String] ?? [])
      canUndo = message["canUndo"] as? Bool == true
      canRedo = message["canRedo"] as? Bool == true
      isFocused = message["focused"] as? Bool == true
      if !enabled { resetLink() }
    case "link":
      guard message["id"] as? Int == linkSessionID, linkFocusTransition == .opening, enabled else { return }
      targetHref = message["href"] as? String ?? ""
      linkTargetAvailable = true
      showLinkInput = true
      linkFocusTransition = nil
      validateLinkDraft()
    case "linkTarget":
      guard message["id"] as? Int == linkSessionID, showLinkInput else { return }
      if let href = message["href"] as? String {
        if message["targetChanged"] as? Bool == true,
           editedLinkDraft?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == true {
          editedLinkDraft = nil
        }
        targetHref = href
      }
      linkTargetAvailable = message["available"] as? Bool == true
      if linkTargetAvailable { validateLinkDraft() }
    case "height":
      if let height = message["height"] as? Double, measuredHeight != height { measuredHeight = height }
    case "openURL":
      if let value = message["url"] as? String, let url = URL(string: value) { openURL?(url) }
    default: break
    }
  }
}

enum RichTextResources {
  static var bundle: Bundle {
    #if SWIFT_PACKAGE
    .module
    #else
    Bundle(for: SDGRichTextEditorModel.self)
    #endif
  }
}

private final class RichTextWebViewWithoutNavigationBar: WKWebView {
  override var inputAccessoryView: UIView? { nil }
}

@MainActor
private final class RichTextWebDelegate: NSObject, WKNavigationDelegate, WKScriptMessageHandler {
  weak var editor: SDGRichTextEditorModel?
  var page: URL?
  init(editor: SDGRichTextEditorModel) { self.editor = editor }

  func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) { editor?.didLoad() }
  func webViewWebContentProcessDidTerminate(_ webView: WKWebView) { editor?.restart() }

  func userContentController(_ controller: WKUserContentController, didReceive message: WKScriptMessage) {
    if message.frameInfo.isMainFrame, let body = message.body as? [String: Any] { editor?.receive(body) }
  }

  func webView(_ webView: WKWebView, decidePolicyFor action: WKNavigationAction) async -> WKNavigationActionPolicy {
    action.request.url == page && action.navigationType != .linkActivated ? .allow : .cancel
  }
}

struct RichTextSurface: UIViewRepresentable {
  let editor: SDGRichTextEditorModel
  let input: Bool
  let enabled: Bool
  let placeholder: String
  var onOpenURL: ((URL) -> Void)? = nil

  func makeUIView(context: Context) -> WKWebView {
    editor.configure(input: input, enabled: enabled, placeholder: placeholder)
    editor.openURL = onOpenURL
    return editor.webView()
  }

  func updateUIView(_ view: WKWebView, context: Context) {
    editor.openURL = onOpenURL
    editor.configure(input: input, enabled: enabled, placeholder: placeholder)
  }
}
