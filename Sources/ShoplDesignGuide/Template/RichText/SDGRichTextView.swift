import SwiftUI

/// 문서 너비에 맞춰 전체 높이로 펼쳐지는 읽기 전용 Rich Text입니다.
public struct SDGRichTextView: View {
  /// 컴포넌트 디자인 버전입니다.
  public static let version = "2.4.61"

  /// 표시에 사용할 Tiptap 호환 HTML 문서입니다.
  public struct Model {
    public var html: String

    /// - Parameter html: 서식이 포함된 HTML입니다. 값이 바뀌면 높이를 다시 측정합니다.
    public init(html: String) { self.html = html }
  }

  private let model: Model?
  private let onOpenURL: ((URL) -> Void)?
  @StateObject private var document: SDGRichTextEditorModel

  /// - Parameters:
  ///   - model: 표시할 문서입니다.
  ///   - onOpenURL: 본문 링크의 URL을 전달합니다. 상대 주소는 호출처가 해당 문서의 기준 URL로 해석합니다.
  ///     생략하면 링크를 눌러도 이동하지 않습니다.
  public init(model: Model, onOpenURL: ((URL) -> Void)? = nil) {
    self.model = model
    self.onOpenURL = onOpenURL
    _document = StateObject(wrappedValue: SDGRichTextEditorModel(initialHTML: model.html))
  }

  /// - Parameters:
  ///   - document: 호출 화면이 보유하는 문서입니다. 지정된 이미지 정책을 읽기 전용 화면에도 적용합니다.
  ///   - onOpenURL: 읽기 전용 본문의 링크를 눌렀을 때 해당 URL을 전달합니다.
  public init(document: SDGRichTextEditorModel, onOpenURL: ((URL) -> Void)? = nil) {
    model = nil
    self.onOpenURL = onOpenURL
    _document = StateObject(wrappedValue: document)
  }

  public var body: some View {
    RichTextSurface(editor: document, input: false, enabled: false, placeholder: "", onOpenURL: onOpenURL)
      .frame(maxWidth: .infinity)
      // WebKit이 첫 문서 높이를 알려주기 전에도 측정할 영역을 남깁니다.
      .frame(height: max(1, document.measuredHeight))
      .onChange(of: model?.html) { html in
        if let html { document.setHTML(html) }
      }
  }
}
