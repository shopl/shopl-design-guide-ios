//
//  SDGBodyFilterChipElement.swift
//  ShoplDesignGuide
//
//  Created by dino on 12/24/26.
//

import SwiftUI

/// Body Filter Chip을 구성하는 개별 필터 Chip입니다.
public struct SDGBodyFilterChipElement: View {
  /// 컴포넌트 디자인 가이드 버전입니다.
  public static let version = "2.4.64"

  /// Figma의 State 프로퍼티이며, 기본 상태와 선택 상태를 표시합니다.
  public enum State: Hashable {
    case `default`
    case selected
  }

  /// 개별 필터의 식별자와 Label, Count, Show Count, State 설정입니다.
  public struct Model: Identifiable, Equatable {
    public let id: String
    public let label: String
    public let count: String?
    public let showCount: Bool
    public let state: State

    /// - Parameters:
    ///   - id: Body Filter Chip 안에서 고유한 필터 식별자입니다.
    ///   - label: Figma의 Label입니다. 최대 16자를 표시하고 초과하는 경우 말줄임표(...)를 붙입니다.
    ///   - count: Figma의 Count입니다. 다중 선택에서 표시할 "+n" 형식의 텍스트입니다. 생략하면 표시하지 않습니다.
    ///   - showCount: Figma의 Show Count입니다. count 값이 있을 때 상태와 독립적으로 노출을 제어하며, 기본값은 false입니다.
    ///   - state: Figma의 State입니다. 기본값은 .default입니다.
    public init(
      id: String,
      label: String,
      count: String? = nil,
      showCount: Bool = false,
      state: State = .default
    ) {
      self.id = id
      self.label = label
      self.count = count
      self.showCount = showCount
      self.state = state
    }
  }

  private let model: Model
  private let onTap: () -> Void

  private let height: CGFloat = 32
  private let dropdownIconSize: CGFloat = 20
  private let outlineWidth: CGFloat = 1
  private let maxLabelLength = 16

  private var displayLabel: String {
    model.label.count > maxLabelLength
      ? String(model.label.prefix(maxLabelLength)) + "..."
      : model.label
  }

  private var backgroundColor: Color {
    model.state == .selected ? .neutral600 : .neutral0
  }

  private var outlineColor: Color {
    model.state == .selected ? .neutral600 : .neutral250
  }

  private var contentColor: SDG.Color {
    model.state == .selected ? .neutral0 : .neutral700
  }

  /// - Parameters:
  ///   - model: 표시할 필터와 디자인 설정입니다. 선택 상태는 호출부가 관리합니다.
  ///   - onTap: 필터를 누를 때 호출합니다.
  public init(
    model: Model,
    onTap: @escaping () -> Void
  ) {
    self.model = model
    self.onTap = onTap
  }

  public var body: some View {
    let shape = RoundedRectangle(cornerRadius: SDGCornerRadius.radius16.rawValue)

    Button(action: onTap) {
      HStack(spacing: SDGSpacing.spacing2.rawValue) {
        Text(displayLabel)
          .typo(.body2_R, contentColor)
          .lineLimit(1)
          .fixedSize(horizontal: true, vertical: false)

        if model.showCount, let count = model.count {
          Text(count)
            .typo(.body2_R, contentColor)
            .lineLimit(1)
            .fixedSize(horizontal: true, vertical: false)
        }

        Image(sdg: .icCommonDropdown)
          .resizable()
          .renderingMode(.template)
          .foregroundStyle(contentColor.color)
          .frame(width: dropdownIconSize, height: dropdownIconSize)
      }
      .padding(.leading, SDGSpacing.spacing12)
      .padding(.trailing, SDGSpacing.spacing8)
      .frame(height: height)
      .background(backgroundColor, in: shape)
      .overlay {
        shape.strokeBorder(outlineColor, lineWidth: outlineWidth)
      }
    }
    .buttonStyle(NoTapAnimationButtonStyle())
  }
}

#Preview {
  HStack(spacing: 8) {
    SDGBodyFilterChipElement(model: .init(id: "a", label: "필터명"), onTap: { })
    SDGBodyFilterChipElement(
      model: .init(id: "b", label: "필터명", count: "+3", showCount: true, state: .selected),
      onTap: { }
    )
  }
}
