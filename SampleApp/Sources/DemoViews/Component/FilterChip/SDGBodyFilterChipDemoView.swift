//
//  SDGBodyFilterChipDemoView.swift
//  ShoplDesignGuide
//
//  Created by dino on 12/24/26.
//

import SwiftUI
import ShoplDesignGuide

struct SDGBodyFilterChipDemoView: View {
  @State private var label = "필터명"
  @State private var count = "+3"
  @State private var showCount = false
  @State private var state: SDGBodyFilterChipElement.State = .default
  @State private var showRefresh = false
  @State private var lastEvent = ""

  var body: some View {
    VStack(alignment: .leading, spacing: 16) {
      SDGBodyFilterChip(
        model: model,
        onRefresh: {
          state = .default
          showRefresh = false
          showCount = false
          lastEvent = "Refresh"
        },
        onTap: { id in
          lastEvent = "Filter: \(id)"
        }
      )
      .padding(.vertical, 24)
      .padding(.horizontal, 16)
      .background(Color.neutral0)
      .overlay {
        RoundedRectangle(cornerRadius: SDGCornerRadius.radius8.rawValue)
          .strokeBorder(Color.neutral200, lineWidth: 1)
      }

      Toggle("Show Refresh", isOn: $showRefresh)

      Text("Filter Chip Element")
        .typo(.body2_SB, .neutral700)

      HStack {
        Text("Label")
        TextField("Label", text: $label)
          .textFieldStyle(.roundedBorder)
      }

      HStack {
        Text("Count")
        TextField("Count", text: $count)
          .textFieldStyle(.roundedBorder)
      }

      Toggle("Show Count", isOn: $showCount)

      Text("State")
        .typo(.body2_R, .neutral700)

      Picker("State", selection: $state) {
        Text("Default").tag(SDGBodyFilterChipElement.State.default)
        Text("Selected").tag(SDGBodyFilterChipElement.State.selected)
      }
      .pickerStyle(.segmented)

      if !lastEvent.isEmpty {
        Text("샘플 이벤트: \(lastEvent)")
          .typo(.body2_R, .neutral700)
      }
    }
    .padding(.horizontal, 16)
    .padding(.top, 16)
    .padding(.bottom, 40)
  }

  private var model: SDGBodyFilterChip.Model {
    .init(
      filters: [
        .init(
          id: "a", label: label, count: count.isEmpty ? nil : count,
          showCount: showCount, state: state
        ),
        .init(id: "b", label: "필터유형B"),
        .init(id: "c", label: "필터유형C"),
        .init(id: "d", label: "필터유형D")
      ],
      showRefresh: showRefresh
    )
  }
}

#Preview {
  SDGBodyFilterChipDemoView()
}
