//
//  SDGDropdownDemoView.swift
//  ShoplDesignGuide
//
//  Created by Jerry on 6/26/26.
//

import SwiftUI
import ShoplDesignGuide

struct SDGDropdownDemoView: View {
  @ObservedObject private var state = SDGDropdownDemoState.shared

  var body: some View {
    previewCard
      .padding(.horizontal, 16)
      .padding(.top, 16)
      .padding(.bottom, 40)
      .frame(maxWidth: .infinity, alignment: .leading)
      .listPopup(
        isPresented: state.isListPopupPresented,
        list: state.listPopupItems,
        selectAction: { id in
          state.selectOption(id: id)
        },
        tapOutsideAction: {
          state.hideListPopup()
        }
      )
  }

  private var previewCard: some View {
    VStack(spacing: 0) {
      stateSelector
      dropdownPreview
    }
    .frame(maxWidth: .infinity)
    .background(Color.neutral0)
    .clipShape(RoundedRectangle(cornerRadius: SDGCornerRadius.radius8.rawValue, style: .continuous))
    .overlay {
      RoundedRectangle(cornerRadius: SDGCornerRadius.radius8.rawValue, style: .continuous)
        .stroke(Color.neutral200, lineWidth: 1)
    }
  }

  private var stateSelector: some View {
    VStack(spacing: 16) {
      VStack(alignment: .leading, spacing: 16) {
        HStack(spacing: 8) {
          stateOption(.default, title: "Default")
          stateOption(.selected, title: "Selected")
        }

        HStack(spacing: 8) {
          stateOption(.disabled, title: "Disabled")
          stateOption(.error, title: "Error")
        }
      }
      .padding(.horizontal, 16)

      Rectangle()
        .fill(Color.neutral200)
        .frame(height: 1)
        .frame(maxWidth: .infinity)
    }
    .padding(.top, 16)
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  private var dropdownPreview: some View {
    SDGDropdown(
      model: state.dropdownModel,
      onTap: {
        state.showListPopup()
      }
    )
    .padding(.horizontal, 16)
    .padding(.vertical, 40)
    .frame(maxWidth: .infinity)
    .background(Color.neutral150)
  }

  private func stateOption(_ option: SDGDropdown.State, title: String) -> some View {
    SDGRadioLabel(
      model: RadioLabelModel(
        id: title,
        isSelected: state.selectedState == option,
        isSelectedColorNeturel: true,
        title: title
      ),
      onTap: { _ in
        state.selectedState = option
      }
    )
    .frame(maxWidth: .infinity, alignment: .leading)
  }
}

#Preview {
  SDGDropdownDemoView()
}
