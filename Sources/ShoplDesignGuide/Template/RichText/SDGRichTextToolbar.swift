import SwiftUI

/// 공유된 편집 모델의 선택 영역에 서식과 링크를 적용하는 키보드 상단 툴바입니다.
/// 편집 화면 하단에 배치할 때는 `sdgRichTextToolbar(editor:model:)`를 사용할 수 있습니다.
/// URL 입력란은 사용자가 입력한 대소문자를 유지합니다.
public struct SDGRichTextToolbar: View {
  /// 컴포넌트 디자인 버전입니다.
  public static let version = "2.4.61"

  /// Figma Background Color에 대응합니다.
  public enum BackgroundColor { case lightGray, white, transparent }

  /// 서식 버튼의 기능과 기본 배치 순서입니다. indent는 문단 인용구를 적용하거나 해제합니다.
  public enum Action: String, CaseIterable, Hashable {
    case undo, redo, h1, h2, h3, bold, italic, underline, strikethrough, highlight
    case bulletList, numberList, leftAlign, centerAlign, rightAlign, justify, indent, link

    var icon: SDG.Image {
      switch self {
      case .undo: .undo
      case .redo: .redo
      case .h1: .h1
      case .h2: .h2
      case .h3: .h3
      case .bold: .bold
      case .italic: .italic
      case .underline: .underline
      case .strikethrough: .strikethrough
      case .highlight: .highlight
      case .bulletList: .bulletList
      case .numberList: .numberList
      case .leftAlign: .leftAlign
      case .centerAlign: .centerAlign
      case .rightAlign: .rightAlign
      case .justify: .justify
      case .indent: .indent
      case .link: .link
      }
    }
  }

  /// Toolbar의 배경, 구분선, 사용할 버튼 및 아이콘을 설정합니다.
  public struct Model {
    public var backgroundColor: BackgroundColor
    public var showTopDivider: Bool
    public var showLinkInputTopDivider: Bool
    public var actions: Set<Action>
    public var icons: [Action: SDG.Image]
    public var linkLabel: String

    /// - Parameters:
    ///   - backgroundColor: 기본 배경은 Light Gray입니다.
    ///   - showTopDivider: Toolbar 바로 위의 구분선을 표시합니다.
    ///   - showLinkInputTopDivider: Link Input 상단 구분선을 독립적으로 표시합니다.
    ///   - actions: 노출할 기능입니다. 생략하면 전체 기능이 가이드 순서로 표시됩니다.
    ///   - icons: Figma Icon 교체값입니다. 지정한 버튼만 기본 아이콘을 교체하며 24pt로 표시합니다.
    ///   - linkLabel: URL 입력란 위에 표시할 라벨입니다.
    public init(backgroundColor: BackgroundColor = .lightGray, showTopDivider: Bool = true,
                showLinkInputTopDivider: Bool = true, actions: Set<Action> = Set(Action.allCases),
                icons: [Action: SDG.Image] = [:], linkLabel: String = "URL 입력") {
      self.backgroundColor = backgroundColor
      self.showTopDivider = showTopDivider
      self.showLinkInputTopDivider = showLinkInputTopDivider
      self.actions = actions
      self.icons = icons
      self.linkLabel = linkLabel
    }
  }

  @ObservedObject private var editor: SDGRichTextEditorModel
  private let model: Model
  private let groups: [[Action]] = [[.h1, .h2, .h3], [.bold, .italic, .underline, .strikethrough, .highlight],
    [.bulletList, .numberList], [.leftAlign, .centerAlign, .rightAlign, .justify], [.indent, .link]]

  /// - Parameters:
  ///   - editor: 대상 Input에 전달한 편집 모델입니다. Show Link Input도 이 모델에서 제어합니다.
  ///   - model: 툴바와 하위 버튼의 표시 설정입니다.
  public init(editor: SDGRichTextEditorModel, model: Model = .init()) {
    self.editor = editor
    self.model = model
  }

  public var body: some View {
    VStack(spacing: 0) {
      if editor.showLinkInput { linkInput }
      if model.showTopDivider { line }
      HStack(spacing: .spacing4) {
        let history = [Action.undo, .redo].filter(model.actions.contains)
        let visibleGroups = groups.map { $0.filter(model.actions.contains) }.filter { !$0.isEmpty }
        ForEach(history, id: \.self) { button($0) }
        if !history.isEmpty && !visibleGroups.isEmpty { separator }
        ScrollView(.horizontal, showsIndicators: false) {
          HStack(spacing: .spacing4) {
            ForEach(visibleGroups, id: \.self) { group in
              if group != visibleGroups.first { separator }
              ForEach(group, id: \.self) { button($0) }
            }
          }
        }
      }
      .padding(.horizontal, .spacing4)
      .frame(height: 44)
      .background(background)
    }
  }

  private var background: Color {
    switch model.backgroundColor {
    case .lightGray: .neutral50
    case .white: .neutral0
    case .transparent: .clear
    }
  }

  private var line: some View { Color.neutral200.frame(height: 1) }
  private var separator: some View { Color.neutral200.frame(width: 1, height: 20) }

  private func button(_ action: Action) -> some View {
    let selected = editor.actions.contains(action.rawValue) || (action == .link && editor.showLinkInput)
    let disabled = !editor.ready || !editor.enabled || (action == .undo && !editor.canUndo) || (action == .redo && !editor.canRedo)
    return Button {
      if action == .link { editor.setShowLinkInput(!editor.showLinkInput) }
      else { editor.format(action.rawValue) }
    } label: {
      ZStack {
        if selected && !disabled {
          RoundedRectangle(cornerRadius: SDGCornerRadius.radius6.rawValue)
            .fill(Color.primary300_10)
            .overlay(RoundedRectangle(cornerRadius: SDGCornerRadius.radius6.rawValue).strokeBorder(Color.primary300_10))
            .frame(width: 32, height: 32)
        }
        let override = model.icons[action]
        Image(sdg: override ?? action.icon)
          .templateIcon(size: override == nil ? 40 : 24,
                        color: disabled ? Color.neutral300 : (selected ? .primary300 : .neutral700))
      }
      .frame(width: 40, height: 40)
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .disabled(disabled)
  }

  private var linkInput: some View {
    VStack(alignment: .leading, spacing: 0) {
      if model.showLinkInputTopDivider { line }
      VStack(alignment: .leading, spacing: .spacing8) {
        Text(model.linkLabel).typo(.body2_R, .neutral700).frame(height: 18)
        HStack(spacing: .spacing4) {
          SDGSimpleInput(style: .outlined, inputField: .white, state: .focused, text: $editor.linkDraft,
                         placeholder: "https://", keyboardType: .URL, maxCount: .max)
            .textInputAutocapitalization(.never)
            .padding(.trailing, .spacing4)
          linkButton(.icCommonCheckS, enabled: editor.canApplyLink, confirm: true) { editor.finishLink(apply: true) }
          linkButton(.icCommonX, enabled: true, confirm: false) { editor.finishLink(apply: false) }
        }
      }
      .padding(.spacing12)
    }
    .background(Color.neutral0)
  }

  private func linkButton(_ icon: SDG.Image, enabled: Bool, confirm: Bool, action: @escaping () -> Void) -> some View {
    Button(action: action) {
      Image(sdg: icon)
        .templateIcon(size: 16, color: confirm ? (enabled ? Color.neutral0 : .neutral350) : .neutral700)
        .frame(width: 40, height: 40)
        .background(confirm && enabled ? Color.primary300 : .neutral50)
        .clipShape(RoundedRectangle(cornerRadius: SDGCornerRadius.radius12.rawValue))
    }
    .buttonStyle(.plain)
    .disabled(!enabled)
  }
}

public extension View {
  /// 스크롤 중에도 툴바가 키보드 위에 머물도록 입력란을 감싸는 화면의 ScrollView 또는 컨테이너에 적용합니다.
  /// 본문을 편집하거나 링크 URL을 입력하는 동안 툴바 높이만큼 공간을 확보합니다.
  /// - Parameters:
  ///   - editor: 이 화면의 SDGRichTextInput에 전달한 편집 모델입니다.
  ///   - model: 툴바 표시 설정입니다. 생략하면 기본 설정으로 모든 서식 버튼을 표시합니다.
  func sdgRichTextToolbar(editor: SDGRichTextEditorModel, model: SDGRichTextToolbar.Model = .init()) -> some View {
    modifier(RichTextToolbarModifier(editor: editor, model: model))
  }
}

private struct RichTextToolbarModifier: ViewModifier {
  @ObservedObject var editor: SDGRichTextEditorModel
  let model: SDGRichTextToolbar.Model

  func body(content: Content) -> some View {
    content.safeAreaInset(edge: .bottom, spacing: 0) {
      if editor.isEditing {
        SDGRichTextToolbar(editor: editor, model: model)
      }
    }
  }
}
