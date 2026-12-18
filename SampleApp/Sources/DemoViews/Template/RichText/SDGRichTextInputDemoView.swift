import ShoplDesignGuide
import SwiftUI

/// Rich Text Input의 동작을 확인하기 위한 임시 샘플 화면입니다.
struct SDGRichTextInputDemoView: View {
  @State private var editor = SDGRichTextEditorModel()
  @State private var allowsImages = true
  @State private var disabled = false
  @State private var error = false
  @State private var placeholder = "입력"
  @State private var maxCount = 500

  var body: some View {
    VStack(alignment: .leading, spacing: 16) {
      SDGRichTextInput(editor: editor, model: .init(placeholder: placeholder, maxCount: maxCount,
                                                   isDisabled: disabled, isError: error))
      Toggle("Allow Images", isOn: $allowsImages)
      Toggle("Disabled", isOn: $disabled)
      Toggle("Error", isOn: $error)
      TextField("Placeholder", text: $placeholder)
      Stepper("Max Count · \(maxCount)", value: $maxCount, in: 0...1000, step: 10)
    }
    .padding()
    .onChange(of: allowsImages) { allowed in
      editor = SDGRichTextEditorModel(initialHTML: editor.document?.html ?? editor.html, allowsImages: allowed)
    }
  }
}

#Preview { SDGRichTextInputDemoView() }
