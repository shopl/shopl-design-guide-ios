//
//  SDGDropdownDemoState.swift
//  ShoplDesignGuide
//
//  Created by Jerry on 6/26/26.
//

import SwiftUI
import ShoplDesignGuide

final class SDGDropdownDemoState: ObservableObject {
  static let shared = SDGDropdownDemoState()

  let inputFields: [(title: String, value: SDGDropdown.InputField)] = [
    ("Neutral 0", .white),
    ("Neutral 50", .lightGray)
  ]
  let options = SDGDropdownDemoOption.samples

  @Published var selectedState: SDGDropdown.State = .default
  @Published var selectedInputFieldIndex = 0
  @Published var placeholder = "Placeholder"
  @Published var text = "Selected Text"
  @Published var isListPopupPresented = false

  // 표시 문구를 편집해도 팝업에서 마지막으로 선택한 옵션은 유지합니다.
  @Published private var selectedOptionID: String?

  private init() { }

  var dropdownModel: SDGDropdown.Model {
    SDGDropdown.Model(
      placeholder: placeholder,
      text: text,
      state: selectedState,
      inputField: inputFields[selectedInputFieldIndex].value
    )
  }

  var listPopupItems: [ListPopupModel] {
    options.map {
      ListPopupModel(
        id: $0.id,
        title: $0.title,
        status: $0.id == selectedOptionID ? .selected : .default
      )
    }
  }

  func showListPopup() {
    guard selectedState != .disabled else { return }
    isListPopupPresented = true
  }

  func hideListPopup() {
    isListPopupPresented = false
  }

  func selectOption(id: String) {
    guard let option = options.first(where: { $0.id == id }) else { return }
    selectedOptionID = option.id
    text = option.title
    isListPopupPresented = false

    if selectedState == .default {
      selectedState = .selected
    }
  }
}

struct SDGDropdownDemoOption: Identifiable, Equatable {
  let id: String
  let title: String

  static let samples: [SDGDropdownDemoOption] = [
    SDGDropdownDemoOption(
      id: "poem",
      title: "가슴속에 못 시인의 나의 별이 봅니다. 어머님, 멀리 별 이런 나는 추억과 남은 걱정도 쓸쓸함과 있습니다."
    ),
    SDGDropdownDemoOption(id: "verse", title: "가슴속에 못 시인의 나의 별이 봅니다."),
    SDGDropdownDemoOption(id: "mother", title: "어머님"),
    SDGDropdownDemoOption(id: "closing", title: "걱정도 쓸쓸함과 있습니다.")
  ]
}
