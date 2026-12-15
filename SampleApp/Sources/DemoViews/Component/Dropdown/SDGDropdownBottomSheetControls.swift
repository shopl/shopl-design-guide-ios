//
//  SDGDropdownBottomSheetControls.swift
//  ShoplDesignGuide
//
//  Created by Jerry on 6/26/26.
//

import SwiftUI
import ShoplDesignGuide

struct SDGDropdownBottomSheetControls: View {
  @Environment(\.isSampleBottomSheetAtLargestDetent) private var isAtLargestDetent
  @ObservedObject private var state = SDGDropdownDemoState.shared

  var body: some View {
    SDGSampleBottomSheetControlSection(spacing: 16) {
      Text(sdg: "배경 컬러")
        .typo(.body1_SB, .neutral700)
        .frame(maxWidth: .infinity, alignment: .leading)

      SDGSegment(
        selectedSegmentIndex: $state.selectedInputFieldIndex,
        textLine: .one,
        items: state.inputFields.map(\.title)
      )

      // 가이드의 기본 시트에는 배경 선택만 표시하고, 펼친 시트에서 문구를 편집합니다.
      if isAtLargestDetent {
        textControl
      }
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  private var textControl: some View {
    let isDefault = state.selectedState == .default
    let title = isDefault ? "Placeholder" : "Text"

    return SDGSampleBottomSheetControlRow(title: title) {
      TextField(title, text: isDefault ? $state.placeholder : $state.text)
        .textFieldStyle(.roundedBorder)
    }
    .id(isDefault)
  }
}

#Preview {
  SDGDropdownBottomSheetControls()
    .padding(.vertical, 24)
    .background(Color.neutral0)
}
