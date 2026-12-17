//
//  SDGBasicHistoryBottomSheetControls.swift
//  ShoplDesignGuide
//
//  Created by dino on 12/17/26.
//

import SwiftUI
import ShoplDesignGuide

struct SDGBasicHistoryBottomSheetControls: View {
  @ObservedObject var controls: SDGBasicHistoryDemoControls

  var body: some View {
    VStack(spacing: .spacing28) {
      SDGSampleBottomSheetControlSection {
        Text(sdg: "Timeline").typo(.body1_SB, .neutral700)
        SDGSegment(
          selectedSegmentIndex: $controls.positionIndex,
          textLine: .one,
          items: controls.positions.map(\.title)
        )
      }

      SDGSampleBottomSheetDivider()

      SDGSampleBottomSheetControlSection {
        Text(sdg: "Header Text").typo(.body1_SB, .neutral700)
        SDGSegment(
          selectedSegmentIndex: $controls.fontWeightIndex,
          textLine: .one,
          items: ["텍스트 기본형", "텍스트 강조형"]
        )
      }

      SDGSampleBottomSheetDivider()
      textSection("Main Text", isOn: $controls.showMainText, longText: $controls.longMainText)
      SDGSampleBottomSheetDivider()
      textSection("Status", isOn: $controls.showStatus, longText: $controls.longStatus)
      SDGSampleBottomSheetDivider()
      userInfoSection
      SDGSampleBottomSheetDivider()
      bodyDetailSection
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  private func textSection(_ title: String, isOn: Binding<Bool>, longText: Binding<Bool>) -> some View {
    SDGSampleBottomSheetControlSection {
      toggleRow(title, isOn: isOn)
      toggleRow("긴 텍스트 노출", isOn: longText, isEnabled: isOn.wrappedValue)
    }
  }

  private var userInfoSection: some View {
    SDGSampleBottomSheetControlSection {
      toggleRow("User Info", isOn: $controls.showUserInfo)
      if controls.showUserInfo {
        SDGSegment(
          selectedSegmentIndex: $controls.backgroundIndex,
          textLine: .one,
          items: ["배경 있음", "배경 없음"]
        )
        SDGSegment(
          selectedSegmentIndex: $controls.typeIndex,
          textLine: .one,
          items: ["Basic", "Simple"]
        )
        TextField("User Name", text: $controls.userName)
          .textFieldStyle(.roundedBorder)
        if controls.typeIndex == 0 {
          TextField("Sub Data", text: $controls.subData)
            .textFieldStyle(.roundedBorder)
        }
      }
    }
  }

  private var bodyDetailSection: some View {
    SDGSampleBottomSheetControlSection {
      toggleRow("Body Detail", isOn: $controls.showBodyItem)
      toggleRow("Label 노출", isOn: $controls.showBodyDetailLabel, isEnabled: controls.showBodyItem)
      if controls.showBodyItem && controls.showBodyDetailLabel {
        TextField("Body Detail Label", text: $controls.bodyDetailLabel)
          .textFieldStyle(.roundedBorder)
      }
    }
  }

  private func toggleRow(_ title: String, isOn: Binding<Bool>, isEnabled: Bool = true) -> some View {
    SDGSampleBottomSheetControlRow(title: title) {
      SDGToggle(size: .m, isEnabled: isEnabled, isOn: isOn)
    }
  }
}
