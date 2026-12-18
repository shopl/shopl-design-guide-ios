//
//  SDGSelectInput.swift
//  ShoplDesignGuide
//
//  Created by dino on 3/18/26.
//

import SwiftUI

/// 텍스트·아바타·이미지로 선택값을 표시하고 필드 탭을 호출 화면에 전달합니다.
/// 아바타에 이미지 재시도 아이콘이 보이면 해당 영역을 눌러 같은 이미지를 다시 받습니다.
/// 이미지 행마다 단일 선택의 끝 말줄임과 다중 선택의 중간 말줄임을 지정할 수 있습니다.
public struct SDGSelectInput: View {
  /// 이 컴포넌트에 적용한 디자인 가이드 버전입니다.
  public static let version: String = "2.3.51"

  private let model: SelectInputModel
  private let onClearTapped: (() -> Void)?
  private let onTapped: () -> Void

  /// - Parameters:
  ///   - model: 호출부가 소유하는 선택값과 표시 설정입니다.
  ///   - onTapped: 활성 필드를 누르면 호출합니다. 아바타의 재시도 영역은 이미지 재요청을 처리합니다.
  public init(
    model: SelectInputModel,
    onTapped: @escaping () -> Void
  ) {
    self.init(model: model, onClearTapped: nil, onTapped: onTapped)
  }

  /// - Parameters:
  ///   - model: 호출부가 소유하는 선택값과 표시 설정입니다.
  ///   - onClearTapped: Selected에서 표시된 Clear를 누르면 단독으로 호출합니다.
  ///     호출부가 선택값과 상태를 갱신합니다. nil이면 Clear 영역도 필드의 탭 동작을 따릅니다.
  ///   - onTapped: 필드의 선택 동작입니다. 아바타 재시도 탭은 이 콜백을 호출하지 않습니다.
  ///     Disabled에서는 필드, Clear, 아바타 재시도 탭을 모두 차단합니다.
  public init(
    model: SelectInputModel,
    onClearTapped: (() -> Void)?,
    onTapped: @escaping () -> Void
  ) {
    self.model = model
    self.onClearTapped = onClearTapped
    self.onTapped = onTapped
  }

  public var body: some View {
    let elements = model.state == .default ? [] : model.elements
    ZStack {
      // Clear와 재시도 탭이 필드 선택으로 전파되지 않도록 형제 버튼으로 둡니다.
      selectionButton(label: elements.isEmpty ? model.placeholder : elements.map(\.text).joined(separator: ", "))
      content(elements)
    }
    .frame(height: elements.count == 2 ? 80 : 40)
    .background(backgroundColor, in: RoundedRectangle(cornerRadius: 12))
    .disabled(isDisabled)
    .allowsHitTesting(!isDisabled)
    .accessibilityElement(children: .contain)
  }
}

private extension SDGSelectInput {
  var isDisabled: Bool {
    model.state == .disabled
  }

  var backgroundColor: Color {
    (model.state == .error ? SDG.Color.red300_10 : model.inputField.color).color
  }

  func selectionButton(label: String) -> some View {
    Button(action: onTapped) {
      RoundedRectangle(cornerRadius: 12)
        .fill(Color.clear)
        .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityLabel(label)
    .accessibilityHint(isDisabled ? "비활성화됨" : "선택")
  }

  func content(_ elements: [SelectInputModel.SelectedElement]) -> some View {
    HStack(alignment: .center, spacing: 10) {
      selectedElements(elements)

      if model.showClearIcon {
        clearControl
      }

      if !isDisabled {
        chevronIcon
      }
    }
    .padding(.horizontal, 12)
  }

  func selectedElements(_ elements: [SelectInputModel.SelectedElement]) -> some View {
    VStack(spacing: 0) {
      if elements.isEmpty {
        elementView(nil)
      } else {
        ForEach(Array(elements.enumerated()), id: \.offset) { _, element in
          elementView(element)
        }
      }
    }
  }

  func elementView(_ element: SelectInputModel.SelectedElement?) -> some View {
    SDGSelectInputElementView(
      element: element,
      placeholder: model.placeholder,
      state: model.state,
      isMultipleSelection: element.map { $0.isMultipleSelection ?? model.isMultipleSelection } ?? false
    )
  }

  @ViewBuilder
  var clearControl: some View {
    if model.state == .selected, let onClearTapped {
      Button(action: onClearTapped) {
        clearIcon
          .contentShape(Rectangle())
      }
      .buttonStyle(.plain)
      .accessibilityLabel("선택 초기화")
    } else {
      // 별도 초기화 액션이 없으면 필드의 터치 정책을 따릅니다.
      clearIcon
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
  }

  var clearIcon: some View {
    SDG.Image.icInputDelete.image
      .resizable()
      .frame(width: 18, height: 18)
      .frame(width: 24, height: 28)
  }

  var chevronIcon: some View {
    SDG.Image.icCommonNext.image
      .templateIcon(size: 24, color: SDG.Color.neutral700.color)
      .frame(width: 24, height: 28)
      .allowsHitTesting(false)
      .accessibilityHidden(true)
  }
}

private struct SDGSelectInputElementView: View {
  let element: SDGSelectInput.SelectInputModel.SelectedElement?
  let placeholder: String
  let state: SDGSelectInput.SelectInputModel.State
  let isMultipleSelection: Bool

  var body: some View {
    HStack(alignment: .center, spacing: 10) {
      switch element?.visual {
      case let .avatar(userId, imageURL):
        SDGAvatar(
          model: .init(
            userId: userId, imageURL: imageURL, size: .s,
            showFace: true, showIc: false, showOutline: false, showRetry: false
          )
        )
      case let .image(image, type):
        SDGSelectInput.SelectedElementImage(image: image, type: type)
          .allowsHitTesting(false)
          .accessibilityHidden(true)
      case let .custom(view):
        view
          .allowsHitTesting(false)
          .accessibilityHidden(true)
      case nil:
        EmptyView()
      }

      Text(state == .default ? placeholder : element?.text ?? placeholder)
        .typo(.body1_R, state == .default ? .neutral350 : .neutral700)
        .frame(maxWidth: .infinity, alignment: .leading)
        .lineLimit(1)
        .truncationMode(isMultipleSelection ? .middle : .tail)
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
    .frame(height: 40)
    .opacity(state == .disabled ? 0.3 : 1)
  }
}
