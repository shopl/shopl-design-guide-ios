//
//  SDGDropdownFormDemoView.swift
//  ShoplDesignGuide
//
//  Created by dino on 12/15/26.
//

import SwiftUI
import ShoplDesignGuide

struct SDGDropdownFormDemoView: View {
  @State private var selectedTypeIndex = 0
  @State private var state: SDGDropdownForm.State = .default
  @State private var selectedOptionID: String?
  @State private var isListPopupPresented = false

  private let tabs: [SDGScrollTab.Item] = [
    .init(id: "empha", title: "Empha"),
    .init(id: "normal", title: "Normal")
  ]
  private let options = SDGDropdownDemoOption.samples
  private let previewText = "Selected Text"

  var body: some View {
    VStack(spacing: 16) {
      VStack(alignment: .leading, spacing: 16) {
        typeSelector
        previewCard
      }
      .padding(.horizontal, 16)
      .padding(.top, 16)

      separator
      usageGuidelines
    }
    .padding(.bottom, 40)
    .frame(maxWidth: .infinity)
    .listPopup(
      isPresented: isListPopupPresented,
      list: options.map { option in
        ListPopupModel(
          id: option.id,
          title: option.title,
          status: option.id == selectedOptionID ? .selected : .default
        )
      },
      selectAction: { id in
        selectedOptionID = id
        state = .completed
        isListPopupPresented = false
      },
      tapOutsideAction: {
        isListPopupPresented = false
      }
    )
  }

  private var typeSelector: some View {
    VStack(alignment: .leading, spacing: 4) {
      Text(sdg: "Type")
        .typo(.body3_SB, .neutral350)

      SDGScrollTab(style: .onlyText, items: tabs, selectedIndex: selectedTypeIndex) {
        selectedTypeIndex = $0
      }
    }
  }

  private var previewCard: some View {
    let shape = RoundedRectangle(cornerRadius: SDGCornerRadius.radius8.rawValue, style: .continuous)

    return VStack(spacing: 0) {
      VStack(alignment: .leading, spacing: 16) {
        HStack(spacing: 8) {
          stateOption(.default, title: "Default")
          stateOption(.completed, title: "Completed")
        }
        stateOption(.disabled, title: "Disabled")
      }
      .padding(16)

      separator

      formPreview
        .padding(.horizontal, 16)
        .padding(.vertical, 40)
    }
    .frame(maxWidth: .infinity)
    .overlay {
      shape.strokeBorder(Color.neutral200, lineWidth: 1)
        .allowsHitTesting(false)
    }
  }

  private func stateOption(_ option: SDGDropdownForm.State, title: String) -> some View {
    SDGRadioLabel(
      model: RadioLabelModel(
        id: title,
        isSelected: state == option,
        isSelectedColorNeturel: true,
        title: title
      ),
      onTap: { _ in
        state = option
        if option == .default {
          selectedOptionID = nil
        }
      }
    )
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  private var formPreview: some View {
    SDGDropdownForm(
      model: .init(
        label: "Label",
        labelFontWeight: selectedTypeIndex == 0 ? .bold : .normal,
        showLabelIc: true,
        labelIcon: .init(image: Image(sdg: .icCommonHelp2), tintColor: .neutral400),
        showRefreshButton: true,
        state: state,
        placeholder: previewText,
        text: options.first(where: { $0.id == selectedOptionID })?.title ?? previewText
      ),
      onRefresh: {
        selectedOptionID = nil
        state = .default
      },
      onSelect: {
        isListPopupPresented = true
      }
    )
  }

  private var usageGuidelines: some View {
    VStack(alignment: .leading, spacing: 8) {
      Text(sdg: "Usage Guidelines")
        .typo(.body3_SB, .neutral350)
      Text(sdg: "필수 항목은 라벨 끝에 빨간색 별표(*)를 표시합니다.")
      Text(sdg: "라벨이 길면 줄바꿈해 전체를 표시합니다.")
      Text(sdg: "선택 항목은 List Popup으로 제공합니다.")
      Text(sdg: "선택이 필수인 경우 초기화 버튼을 표시하지 않습니다.")
    }
    .typo(.body2_SB, .neutral500)
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding(.horizontal, 16)
    .padding(.top, 4)
  }

  private var separator: some View {
    Rectangle()
      .fill(Color.neutral200)
      .frame(height: 1)
  }
}

#Preview {
  SDGDropdownFormDemoView()
}
