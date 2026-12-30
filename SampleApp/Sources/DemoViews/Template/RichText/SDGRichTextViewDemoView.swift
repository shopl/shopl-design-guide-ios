import ShoplDesignGuide
import SwiftUI

/// Rich Text View의 동작을 확인하기 위한 임시 샘플 화면입니다.
struct SDGRichTextViewDemoView: View {
  private let documentURL = URL(string: "https://shoplworks.com")
  @StateObject private var editor = SDGRichTextEditorModel(initialHTML: "<h2>제목</h2><p>본문의 <strong>강조</strong>와 <a href='/'>링크</a></p><blockquote><p>인용문</p></blockquote>")
  @State private var editing = false
  @Environment(\.openURL) private var openURL

  var body: some View {
    VStack(alignment: .leading, spacing: 16) {
      Toggle("본문 편집", isOn: $editing)
      if editing {
        SDGRichTextInput(editor: editor, model: .init(maxCount: 500))
      }
      SDGRichTextView(model: .init(html: editor.html)) { link in
        if let url = URL(string: link.relativeString, relativeTo: documentURL) { openURL(url.absoluteURL) }
      }
    }
    .padding()
  }
}

#Preview { SDGRichTextViewDemoView() }
