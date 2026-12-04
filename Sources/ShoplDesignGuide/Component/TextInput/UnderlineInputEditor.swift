import SwiftUI
import UIKit

/// 한 UITextField를 계속 사용해 검증 색상이나 마스킹 전환 중에도 편집 세션을 유지합니다.
struct UnderlineInputEditor: UIViewRepresentable {
  @Binding var text: String
  let placeholder: String
  let masked: Bool
  let disabled: Bool
  let wantsFocus: Bool
  let moveToEnd: Bool
  let onFocusChange: (Bool) -> Void

  func makeCoordinator() -> Coordinator { Coordinator(self) }

  func makeUIView(context: Context) -> Field {
    let field = Field()
    let typography = SDG.Typography.title2_R
    field.font = SDG.Font.asset(weight: typography.weight).font(size: typography.size)
    field.textColor = SDG.Color.neutral700.uiColor
    field.tintColor = SDG.Color.neutral700.uiColor
    field.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
    field.setContentHuggingPriority(.defaultLow, for: .horizontal)
    field.delegate = context.coordinator
    field.addTarget(
      context.coordinator,
      action: #selector(Coordinator.edited(_:)),
      for: .editingChanged
    )
    return field
  }

  func updateUIView(_ field: Field, context: Context) {
    context.coordinator.editor = self
    if field.placeholder != placeholder {
      field.attributedPlaceholder = NSAttributedString(
        string: placeholder,
        attributes: [.foregroundColor: SDG.Color.neutral350.uiColor]
      )
    }
    if field.text != text { field.text = text }
    if field.isSecureTextEntry != masked {
      field.setMasking(masked)
    }
    field.isUserInteractionEnabled = !disabled
    field.wantsFocus = wantsFocus && !disabled
    field.moveToEnd = moveToEnd
    field.syncFocus()
  }

  final class Field: UITextField {
    var wantsFocus = false
    var moveToEnd = false
    private(set) var restoringText = false

    override func didMoveToWindow() {
      super.didMoveToWindow()
      if window != nil { syncFocus() }
    }

    func syncFocus() {
      guard window != nil, wantsFocus != isFirstResponder else { return }
      // SwiftUI가 속성을 적용하는 도중에 편집 콜백으로 바인딩을 다시 쓰지 않습니다.
      DispatchQueue.main.async { [weak self] in
        guard let self,
          window != nil,
          wantsFocus != isFirstResponder
        else {
          return
        }
        if wantsFocus {
          let placeAtEnd = moveToEnd
          if becomeFirstResponder(), placeAtEnd {
            selectedTextRange = textRange(from: endOfDocument, to: endOfDocument)
          }
        } else {
          resignFirstResponder()
        }
      }
    }

    func setMasking(_ masked: Bool) {
      let selection = selectionOffsets
      isSecureTextEntry = masked
      if isFirstResponder {
        if masked { restoreSecureBuffer() }
        if let selection,
          let start = position(from: beginningOfDocument, offset: selection.lowerBound),
          let end = position(from: beginningOfDocument, offset: selection.upperBound) {
          selectedTextRange = textRange(from: start, to: end)
        }
      }
    }

    private var selectionOffsets: Range<Int>? {
      guard let range = selectedTextRange else { return nil }
      let start = offset(from: beginningOfDocument, to: range.start)
      let end = offset(from: beginningOfDocument, to: range.end)
      return start..<end
    }

    // UIKit은 보안 필드에 다시 입력할 때 기존 값을 지울 수 있어 편집 버퍼에 원문을 복원합니다.
    func restoreSecureBuffer() {
      guard let value = text, !value.isEmpty else { return }
      restoringText = true
      text = ""
      insertText(value)
      restoringText = false
    }
  }

  final class Coordinator: NSObject, UITextFieldDelegate {
    var editor: UnderlineInputEditor

    init(_ editor: UnderlineInputEditor) { self.editor = editor }

    @objc func edited(_ field: Field) {
      if !field.restoringText { editor.text = field.text ?? "" }
    }

    func textFieldDidBeginEditing(_ textField: UITextField) {
      if let field = textField as? Field, field.isSecureTextEntry { field.restoreSecureBuffer() }
      editor.onFocusChange(true)
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
      editor.onFocusChange(false)
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
      textField.resignFirstResponder()
      return true
    }
  }
}
