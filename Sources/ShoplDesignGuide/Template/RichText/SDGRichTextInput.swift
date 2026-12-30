import SwiftUI

/// Tiptap 문서의 고정 높이 편집 영역과 글자 수를 표시합니다.
public struct SDGRichTextInput: View {
  /// 컴포넌트 디자인 버전입니다.
  public static let version = "2.4.61"

  /// Text Area와 Counter의 설정입니다. 실제 내용과 글자 수는 편집 모델이 제공합니다.
  public struct Model {
    public var placeholder: String
    public var maxCount: Int
    public var isDisabled: Bool
    public var isError: Bool

    /// - Parameters:
    ///   - placeholder: 빈 본문에 표시할 Placeholder입니다.
    ///   - maxCount: Max Count로 표시할 화면별 최대 글자 수입니다. 초과해도 입력을 유지합니다.
    ///   - isDisabled: 편집을 잠그고 Disabled 스타일을 우선 적용합니다.
    ///   - isError: 호출 화면의 추가 오류 조건입니다. 글자 수 초과와 함께 Error를 결정합니다.
    public init(placeholder: String = "입력", maxCount: Int, isDisabled: Bool = false, isError: Bool = false) {
      self.placeholder = placeholder
      self.maxCount = maxCount
      self.isDisabled = isDisabled
      self.isError = isError
    }
  }

  @ObservedObject private var editor: SDGRichTextEditorModel
  private let model: Model

  /// - Parameters:
  ///   - editor: 호출 화면에서 문서별로 보유하며 Toolbar와 공유하는 모델입니다.
  ///   - model: 입력 영역의 표시 및 편집 설정입니다.
  public init(editor: SDGRichTextEditorModel, model: Model) {
    self.editor = editor
    self.model = model
  }

  private var hasError: Bool { !model.isDisabled && (model.isError || editor.count > model.maxCount) }

  public var body: some View {
    VStack(alignment: .trailing, spacing: .spacing4) {
      RichTextSurface(editor: editor, input: true, enabled: !model.isDisabled, placeholder: model.placeholder)
        .id(ObjectIdentifier(editor))
        .frame(height: 200)
      HStack(spacing: 0) {
        Text(String(editor.count))
          .foregroundStyle(model.isDisabled ? Color.neutral300 : (hasError ? .red300 : .neutral500))
        Text("/" + String(model.maxCount))
          .foregroundStyle(model.isDisabled ? Color.neutral300 : .neutral350)
      }
      .typo(.body3_R)
      .frame(height: 16)
    }
    .padding(.spacing12)
    .background(hasError ? Color.red300_10 : .neutral50)
    .clipShape(RoundedRectangle(cornerRadius: SDGCornerRadius.radius12.rawValue))
  }
}
