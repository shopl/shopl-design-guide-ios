import ShoplDesignGuide
import SwiftUI

/// 상태 라디오로 외부 검증 상태와 실제 입력 포커스의 관계를 확인하는 샘플입니다.
struct SDGUnderlineInputDemoView: View {
  @ObservedObject var controls: SDGUnderlineInputDemoControls
  @State private var state = SDGUnderlineInput.State.default
  @State private var text = ""
  @State private var textBeforeLongExample: String?

  var body: some View {
    VStack(spacing: 0) {
      LazyVGrid(columns: [GridItem(.flexible(), spacing: 8), GridItem(.flexible())], spacing: 16) {
        stateOption(.default, title: "Default")
        stateOption(.focused, title: "Focused")
        stateOption(.completed, title: "Completed")
        stateOption(.disabled, title: "Disabled")
        stateOption(.error, title: "Error")
      }
      .padding(16)

      Rectangle().fill(Color.neutral200).frame(height: 1)

      SDGUnderlineInput(
        model: .init(state: state, placeholder: "Placeholder", showRightIc: controls.isMaskingEnabled),
        text: $text,
        textMasking: $controls.textMasking,
        onFocusChange: focusChanged
      )
      .padding(.horizontal, 16)
      .padding(.vertical, 40)
      .background(Color.neutral150)
    }
    .background(Color.neutral0)
    .clipShape(RoundedRectangle(cornerRadius: SDGCornerRadius.radius8.rawValue))
    .overlay {
      RoundedRectangle(cornerRadius: SDGCornerRadius.radius8.rawValue)
        .strokeBorder(Color.neutral200, lineWidth: 1)
        .allowsHitTesting(false)
    }
    .padding(16)
    .onChange(of: controls.isLongTextEnabled, perform: changeLongText)
    .onDisappear { controls.reset() }
  }

  private func stateOption(_ option: SDGUnderlineInput.State, title: String) -> some View {
    SDGRadioLabel(
      model: .init(id: title, isSelected: state == option, isSelectedColorNeturel: true, title: title),
      onTap: { _ in selectState(option) }
    )
  }

  private func selectState(_ selection: SDGUnderlineInput.State) {
    // 오류 해제만으로는 편집이 끝나지 않으므로 비편집 예시를 선택할 때만 키보드를 닫습니다.
    if state == .error && (selection == .default || selection == .completed) {
      UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
    if selection == .default {
      textBeforeLongExample = nil
      controls.isLongTextEnabled = false
      text = ""
    } else if selection == .completed && text.isEmpty {
      text = "입력한 텍스트"
    }
    state = selection
  }

  private func focusChanged(_ isFocused: Bool) {
    guard state != .error && state != .disabled else { return }
    state = isFocused ? .focused : idleState
  }

  private var idleState: SDGUnderlineInput.State { text.isEmpty ? .default : .completed }

  private func changeLongText(_ enabled: Bool) {
    if enabled {
      textBeforeLongExample = text
      text = "가슴속에 못 시인의 나의 별이 봅니다. 어머님, 멀리 별 이런 나는 추억과 남은 걱정도 쓸쓸함과 있습니다."
    } else if let previousText = textBeforeLongExample {
      text = previousText
      textBeforeLongExample = nil
    }
    if state == .default || state == .completed { state = idleState }
  }
}

/// 본문과 바텀시트가 공유하는 표시 설정입니다. 실제 입력값은 데모 화면이 보관합니다.
final class SDGUnderlineInputDemoControls: ObservableObject {
  @Published var isLongTextEnabled = false
  @Published var isMaskingEnabled = false
  @Published private var isYesSelected = true

  var textMasking: Bool {
    get { isMaskingEnabled && isYesSelected }
    set { isYesSelected = newValue }
  }

  var selectedMaskingIndex: Int {
    get { isYesSelected ? 0 : 1 }
    set { isYesSelected = newValue == 0 }
  }

  func reset() {
    isLongTextEnabled = false
    isMaskingEnabled = false
    isYesSelected = true
  }
}

struct SDGUnderlineInputBottomSheetControls: View {
  @ObservedObject var controls: SDGUnderlineInputDemoControls

  var body: some View {
    VStack(spacing: 28) {
      SDGSampleBottomSheetControlSection {
        SDGSampleBottomSheetControlRow(title: "텍스트 길게 입력") {
          SDGToggle(size: .m, isOn: $controls.isLongTextEnabled)
        }
      }

      SDGSampleBottomSheetDivider()

      SDGSampleBottomSheetControlSection(spacing: 20) {
        SDGSampleBottomSheetControlRow(title: "마스킹 처리") {
          SDGToggle(size: .m, isOn: $controls.isMaskingEnabled)
        }
        SDGSegment(selectedSegmentIndex: $controls.selectedMaskingIndex, textLine: .one, items: ["Yes", "No"])
          .disabled(!controls.isMaskingEnabled)
          .opacity(controls.isMaskingEnabled ? 1 : 0.3)
      }
    }
  }
}
