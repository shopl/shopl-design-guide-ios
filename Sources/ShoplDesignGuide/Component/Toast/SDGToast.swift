//
//  SDGToast.swift
//  ShoplDesignGuide
//
//  Copyright © 2026 Shopl. All rights reserved.
//

import SwiftUI
import UIKit

/// SDG - Toast
///
/// 화면 하단에 잠시 노출하여, 작업 결과나 안내 메시지를 짧게 알려주는 팝업 컴포넌트입니다.
///
/// 반투명 Background 위에 선택적인 Icon과 Label을 가로로 배치합니다.
/// 너비는 상위 영역을 채우고, 높이는 Label 길이에 따라 늘어납니다.
/// 화면 하단 배치는 `View.toast(model:)`을 사용합니다.
/// 노출 시간·자동 사라짐 등 동작 규칙은 가이드에 정의되지 않아 호출부에서 관리합니다.
/// - [Figma](https://www.figma.com/design/qWVshatQ9eqoIn4fdEZqWy/SDG?node-id=31027-880&m=dev)
public struct SDGToast: View {
  /// 적용한 Toast 컴포넌트 디자인 가이드 버전입니다.
  public static let version = "2.4.65"

  /// Toast 하나를 구성하는 입력값입니다.
  ///
  /// Figma 컴포넌트 프로퍼티와 다음과 같이 대응합니다.
  /// - `Label` → `label`
  /// - `Show Icon` → `showIcon`
  /// - `Icon`(Instance Swap) → `icon`
  ///
  /// 호출부 상태(예: TCA State)에서 바로 쓸 수 있도록 `Equatable`을 채택합니다.
  public struct Model: Equatable {
    public let label: String
    public let showIcon: Bool
    public let icon: Image

    /// - Parameters:
    ///   - label: 표시할 문구입니다. 말줄임 없이 전체를 표시하며, 길어지면 줄바꿈합니다.
    ///   - showIcon: 아이콘 표시 여부입니다. 기본값은 가이드의 기본값인 `true`입니다.
    ///     `false`이면 아이콘 영역과 Label과의 간격이 함께 사라집니다.
    ///   - icon: Label 왼쪽에 20×20pt로 표시할 아이콘입니다. 기본값은 `ic_common_check_s`이며,
    ///     template 렌더링으로 Neutral/0 색을 입힙니다. `showIcon`이 `false`이면 사용하지 않습니다.
    public init(
      label: String,
      showIcon: Bool = true,
      icon: Image = Image(sdg: .icCommonCheckS)
    ) {
      self.label = label
      self.showIcon = showIcon
      self.icon = icon
    }
  }

  private let model: Model

  private let iconSize: CGFloat = 20

  /// - Parameter model: 문구·아이콘 표시 여부·아이콘을 담은 Toast 입력값입니다.
  public init(model: Model) {
    self.model = model
  }

  public var body: some View {
    HStack(alignment: .top, spacing: SDGSpacing.spacing4.rawValue) {
      if model.showIcon {
        model.icon
          .resizable()
          .renderingMode(.template)
          .scaledToFit()
          .foregroundStyle(.neutral0)
          .frame(width: iconSize, height: iconSize)
      }

      Text(sdg: model.label)
        .typo(.body1_R, .neutral0)
        // 상위 뷰의 lineLimit을 상속하지 않고 전체 문구를 줄바꿈해 보여준다.
        .lineLimit(nil)
        .multilineTextAlignment(.leading)
        .fixedSize(horizontal: false, vertical: true)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    .padding(.horizontal, .spacing20)
    .padding(.vertical, .spacing16)
    .frame(maxWidth: .infinity, alignment: .leading)
    // 가이드 Background: [Special/BK-70] (#000000, Opacity 70%)
    .background(Color.sdgBlack_70)
    .clipShape(RoundedRectangle(cornerRadius: SDGCornerRadius.radius16.rawValue))
    .accessibilityElement(children: .combine)
  }
}

extension View {
  /// 화면 하단에 Toast를 배치합니다.
  ///
  /// 적용한 View의 하단에서 20pt 위, 좌우 28pt 여백을 두고 너비를 채워 표시합니다.
  /// 하단 기준은 SwiftUI overlay의 기본 레이아웃(안전 영역 내부)을 따릅니다.
  ///
  /// - Parameter model: 표시할 Toast 입력값입니다. `nil`이면 표시하지 않습니다.
  ///
  /// Toast는 터치를 받지 않아(`allowsHitTesting(false)`) 노출 중에도 아래 영역을 조작할 수 있습니다.
  ///
  /// 표시 상태는 호출부가 소유합니다. 노출 시간·자동 사라짐·전환 효과는 이 모디파이어에서 정하지 않으며,
  /// 호출부가 `model`을 `nil`로 바꿔야 사라집니다. 전환 효과가 필요하면 호출부에서 `withAnimation` 등으로 적용합니다.
  public func toast(model: SDGToast.Model?) -> some View {
    overlay(alignment: .bottom) {
      if let model {
        SDGToast(model: model)
          .padding(.horizontal, .spacing28)
          .padding(.bottom, .spacing20)
          // 안내 전용이므로 노출 중에도 아래 버튼 등 다른 영역의 터치를 막지 않는다.
          .allowsHitTesting(false)
          // 노출되거나 노출 중 문구가 바뀌면 VoiceOver가 문구를 읽도록 알린다.
          .onAppear {
            UIAccessibility.post(notification: .announcement, argument: model.label)
          }
          .onChange(of: model.label) { label in
            UIAccessibility.post(notification: .announcement, argument: label)
          }
      }
    }
  }
}

#Preview {
  VStack(spacing: 20) {
    SDGToast(model: .init(label: "저장되었습니다."))
    SDGToast(model: .init(label: "문구가 길어지는 경우 줄바꿈하여 전체 내용을 보여주며, 토스트 팝업의 높이가 늘어납니다."))
    SDGToast(model: .init(label: "저장되었습니다.", showIcon: false))
  }
  .frame(width: 319)
  .padding(20)
}
