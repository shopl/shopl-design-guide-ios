// Created by dino.

import SwiftUI

import ShoplDesignGuide

struct SDGNaviFilterChipDemoView: View {
  @State private var selectedIDs: Set<String> = ["group", "position"]
  @State private var label = "영업팀"
  @State private var countText = "+1"
  @State private var showCount = true
  @State private var showRefresh = true
  @State private var useLightGray = false

  private var chipBackground: SDGNaviFilterChip.ChipBackground {
    useLightGray ? .lightGray : .white
  }

  private var filters: [SDGNaviFilterChip.Filter] {
    [
      .init(
        id: "group",
        label: label,
        countText: countText,
        showCount: showCount,
        backgroundColor: chipBackground
      ),
      .init(id: "position", label: "매니저", countText: nil, backgroundColor: chipBackground)
    ].filter { selectedIDs.contains($0.id) }
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 16) {
      SDGNaviFilterChip(
        filters: filters,
        backgroundColor: useLightGray ? .neutral0 : .neutral100,
        showRefresh: showRefresh,
        refreshBackgroundColor: chipBackground,
        refresh: { selectedIDs.removeAll() },
        remove: { _ = selectedIDs.remove($0) }
      )

      VStack(alignment: .leading, spacing: 12) {
        TextField("Label", text: $label)
          .textFieldStyle(.roundedBorder)
        TextField("Count", text: $countText)
          .textFieldStyle(.roundedBorder)
        Toggle("Show Count", isOn: $showCount)
        Toggle("Show Refresh", isOn: $showRefresh)
        Toggle("Light Gray", isOn: $useLightGray)
        Button("예시 필터 다시 선택") {
          selectedIDs = ["group", "position"]
        }
      }
      .padding(.horizontal, 16)
    }
    .padding(.vertical, 16)
  }
}
