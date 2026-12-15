//
//  SDGListHeaderLabel.swift
//  ShoplDesignGuide
//
//  Created by kai on 1/8/26.
//  Copyright © 2026 Shopl. All rights reserved.
//

import SwiftUI

/// 리스트 그룹의 제목과 선택적인 건수 및 드롭다운 아이콘을 표시하는 헤더입니다.
///
/// https://www.figma.com/design/qWVshatQ9eqoIn4fdEZqWy/SDG?m=dev&node-id=22084-3889
public struct SDGListHeaderLabel: View {

  /// List Header Label의 디자인 가이드 버전입니다.
  public static let version = "2.4.67"

  /// Figma의 Label, Show Count, Count Value, Show Dropdown에 대응하는 표시 설정입니다.
  public struct Model {
    let label: String
    let showCount: Bool
    let countValue: String
    let showDropdown: Bool

    /// 리스트 헤더에 표시할 항목을 설정합니다.
    /// - Parameters:
    ///   - label: Figma의 Label에 해당하는 리스트 그룹의 제목입니다.
    ///   - showCount: Figma의 Show Count에 해당하는 건수 표시 여부입니다. `false`여도 `countValue`는 보존합니다.
    ///   - countValue: Figma의 Count Value에 해당하는 건수 문자열입니다. 호출부에서 로케일과 자릿수에 맞게 포맷한 값을 괄호 없이 전달하면 헤더가 괄호를 붙입니다.
    ///   - showDropdown: Figma의 Show Dropdown에 해당하는 드롭다운 아이콘 표시 여부입니다.
    public init(label: String, showCount: Bool, countValue: String, showDropdown: Bool) {
      self.label = label
      self.showCount = showCount
      self.countValue = countValue
      self.showDropdown = showDropdown
    }
  }

  private let model: Model
  private let onDropdownTap: (() -> Void)?

  /// 표시 전용 리스트 헤더를 구성합니다.
  /// - Parameter model: 제목, 건수 및 드롭다운 아이콘의 표시 설정입니다.
  public init(model: Model) {
    self.init(model: model, onDropdownTap: nil)
  }

  /// 드롭다운 탭을 호출 화면에 전달하는 리스트 헤더를 구성합니다.
  /// - Parameters:
  ///   - model: 제목, 건수 및 드롭다운 아이콘의 표시 설정입니다.
  ///   - onDropdownTap: `showDropdown`이 `true`일 때 제목, 건수 또는 아이콘을 탭하면 한 번 호출합니다.
  ///     `nil`이면 표시 전용으로 동작합니다. 팝업 종류와 표시 상태는 호출 화면에서 관리합니다.
  public init(model: Model, onDropdownTap: (() -> Void)?) {
    self.model = model
    self.onDropdownTap = onDropdownTap
  }

  public var body: some View {
    HStack(spacing: 0) {
      if model.showDropdown, let onDropdownTap {
        Button(action: onDropdownTap) {
          labelContent
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
      } else {
        labelContent
      }

      // 헤더는 남은 너비를 채우되 탭 영역은 실제 콘텐츠까지만 포함합니다.
      Spacer(minLength: 0)
    }
  }

  private var labelContent: some View {
    HStack(spacing: SDGSpacing.spacing2) {
      Text(verbatim: model.label)
        .typo(.body1_SB, .neutral700)
        .lineLimit(1)
        .truncationMode(.tail)

      if model.showCount {
        Text(verbatim: "(\(model.countValue))")
          .typo(.body1_SB, .neutral700)
          .lineLimit(1)
          // 가용 너비가 줄어들면 제목만 말줄임하고, 포맷된 건수는 그대로 표시합니다.
          .fixedSize(horizontal: true, vertical: false)
          .layoutPriority(1)
      }

      if model.showDropdown {
        Image(sdg: .icCommonDropdown)
          .resizable()
          .frame(width: 20, height: 20)
          .foregroundColor(.neutral700)
          .layoutPriority(1)
      }
    }
  }
}

struct SDGListHeaderLabel_Preview: PreviewProvider {
  static var previews: some View {
    VStack(alignment: .leading) {
      SDGListHeaderLabel(
        model: .init(
          label: "리스트 그룹 이름이 길어 한 줄에 표시하기 어려운 경우",
          showCount: true,
          countValue: "1,234",
          showDropdown: true
        )
      )
      .frame(width: 160)

      SDGListHeaderLabel(
        model: .init(label: "전체", showCount: true, countValue: "0", showDropdown: false)
      )

      SDGListHeaderLabel(
        model: .init(label: "전체", showCount: false, countValue: "0", showDropdown: true)
      )

      SDGListHeaderLabel(
        model: .init(label: "전체", showCount: false, countValue: "0", showDropdown: false)
      )
    }
    .padding()
    .background(Color.neutral250.opacity(0.3))
  }
}
