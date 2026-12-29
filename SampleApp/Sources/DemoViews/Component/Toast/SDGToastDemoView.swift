//
//  SDGToastDemoView.swift
//  ShoplDesignGuide
//

import SwiftUI
import ShoplDesignGuide

struct SDGToastDemoView: View {
  private static let shortLabel = "저장되었습니다."
  private static let longLabel = "문구가 길어지는 경우 줄바꿈하여 전체 내용을 보여주며, 토스트 팝업의 높이가 늘어납니다."

  // 샘플 화면 안에서만 바뀌는 상태입니다. 실제 API 요청은 없습니다.
  @State private var showIcon = true
  @State private var usesLongLabel = false
  @State private var presentedToast: SDGToast.Model?

  var body: some View {
    VStack(alignment: .leading, spacing: 24) {
      VStack(alignment: .leading, spacing: 12) {
        sectionTitle("Example")

        SDGToast(model: .init(label: Self.shortLabel))
        SDGToast(model: .init(label: Self.longLabel))
        SDGToast(model: .init(label: Self.shortLabel, showIcon: false))
      }

      VStack(alignment: .leading, spacing: 12) {
        sectionTitle("Placement")

        Toggle("Show Icon", isOn: $showIcon)
        Toggle("긴 Label (자동 줄바꿈)", isOn: $usesLongLabel)

        Button(presentedToast == nil ? "Toast 표시" : "Toast 숨기기") {
          presentedToast = presentedToast == nil ? currentModel : nil
        }

        screenPreview
      }
    }
    .padding(.horizontal, 16)
    .padding(.top, 16)
    .padding(.bottom, 40)
    .frame(maxWidth: .infinity, alignment: .leading)
    .onChange(of: showIcon) { _ in refreshPresentedToast() }
    .onChange(of: usesLongLabel) { _ in refreshPresentedToast() }
  }

  /// 화면 하단 배치(하단 20pt, 좌우 28pt)를 확인하기 위한 화면 모형입니다.
  private var screenPreview: some View {
    Color.neutral0
      .frame(maxWidth: .infinity)
      .frame(height: 380)
      .toast(model: presentedToast)
      .clipShape(RoundedRectangle(cornerRadius: SDGCornerRadius.radius12.rawValue))
      .overlay {
        RoundedRectangle(cornerRadius: SDGCornerRadius.radius12.rawValue)
          .stroke(Color.neutral200, lineWidth: 1)
      }
  }

  private var currentModel: SDGToast.Model {
    SDGToast.Model(
      label: usesLongLabel ? Self.longLabel : Self.shortLabel,
      showIcon: showIcon
    )
  }

  private func refreshPresentedToast() {
    guard presentedToast != nil else { return }
    presentedToast = currentModel
  }

  private func sectionTitle(_ title: String) -> some View {
    Text(sdg: title)
      .typo(.body3_SB, .neutral350)
      .frame(maxWidth: .infinity, alignment: .leading)
  }
}

#Preview {
  SDGToastDemoView()
}
