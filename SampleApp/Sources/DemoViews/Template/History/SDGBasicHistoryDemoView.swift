//
//  SDGBasicHistoryDemoView.swift
//  ShoplDesignGuide
//
//  Created by dino on 12/17/26.
//

import SwiftUI
import ShoplDesignGuide

/// 미리보기와 바텀시트가 공유하는 샘플 설정입니다.
final class SDGBasicHistoryDemoControls: ObservableObject {
  let positions: [(title: String, value: SDGBasicHistoryModel.Position)] = [
    ("First", .first), ("Top", .top), ("Middle", .middle), ("Bottom", .bottom)
  ]

  @Published var positionIndex = 2
  @Published var fontWeightIndex = 0
  @Published var showMainText = true
  @Published var longMainText = false
  @Published var showStatus = true
  @Published var longStatus = false
  @Published var showUserInfo = true
  @Published var backgroundIndex = 0
  @Published var typeIndex = 0
  @Published var userName = "User Name"
  @Published var subData = "Sub Data"
  @Published var showBodyItem = true
  @Published var showBodyDetailLabel = true
  @Published var bodyDetailLabel = "Label(Optional)"

  var model: SDGBasicHistoryModel {
    .init(
      position: positions[positionIndex].value,
      header: .init(text: "Header Text", fontWeight: fontWeightIndex == 0 ? .normal : .bold),
      showHistoryMainText: showMainText,
      mainText: longMainText ? "점검 항목을 보완하고 매장 점검 보고서를 다시 제출했습니다." : "Main Text",
      showHistoryStatus: showStatus,
      status: longStatus ? "담당자가 수정된 보고서와 첨부 자료를 확인하고 있습니다." : "Status",
      showHistoryUserInfo: showUserInfo,
      userInfo: .init(
        type: typeIndex == 0 ? .basic : .simple,
        background: backgroundIndex == 0,
        userName: userName,
        subData: subData,
        userId: "history_sample_user",
        imageURL: SDGAvatarDemoState.sampleImageURL
      ),
      showHistoryBodyItem: showBodyItem,
      showBodyDetailLabel: showBodyDetailLabel,
      bodyDetailLabel: bodyDetailLabel
    )
  }
}

struct SDGBasicHistoryDemoView: View {
  @ObservedObject var controls: SDGBasicHistoryDemoControls

  var body: some View {
    VStack(alignment: .leading, spacing: .spacing16) {
      SDGBasicHistory(model: controls.model) {
        Text(sdg: "Body Detail")
          .typo(.body3_R, .sdgPurple)
          .frame(maxWidth: .infinity, minHeight: 100)
          .background(Color.sdgPurple.opacity(0.05))
      }
      .padding(.horizontal, .spacing16)
      .padding(.vertical, .spacing40)
      .overlay {
        RoundedRectangle(cornerRadius: SDGCornerRadius.radius8.rawValue)
          .strokeBorder(Color.neutral200, lineWidth: 1)
          .allowsHitTesting(false)
      }
      .padding(.horizontal, .spacing16)

      Rectangle().fill(Color.neutral200).frame(height: 1)

      VStack(alignment: .leading, spacing: .spacing8) {
        Text(sdg: "Usage Guidelines")
          .typo(.body3_SB, .neutral350)
        Text(sdg: "# 이력의 너비는 배치한 영역에 맞춰 늘어나거나 줄어듭니다.")
        Text(sdg: "# 점의 기본 색상은 Neutral/300이며 SDG의 모든 색상을 사용할 수 있습니다.")
        Text(sdg: "# 단독 이력은 First를 사용합니다. 여러 이력은 Top, Middle, Bottom으로 연결합니다.")
        Text(sdg: "# 헤더는 기본형과 강조형을 지원합니다.")
      }
      .typo(.body2_R, .neutral500)
      .padding(.horizontal, .spacing16)
    }
    .padding(.top, .spacing16)
    .padding(.bottom, .spacing40)
  }
}

#Preview {
  SDGBasicHistoryDemoView(controls: .init())
}
