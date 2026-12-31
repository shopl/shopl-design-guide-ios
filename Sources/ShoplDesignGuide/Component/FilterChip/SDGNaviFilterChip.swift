//
//  SDGNaviFilterChip.swift
//  SDGSampleApp
//
//  Created by jerry on 1/12/26.
//  Copyright © 2026 Shopl. All rights reserved.
//

import SwiftUI

/// 상단 내비게이션 아래에 적용된 필터와 초기화 동작을 표시합니다.
/// Figma의 Refresh Chip은 `showRefresh`로 표시하며, Filter Chip은 각 `Filter`로 구성합니다.
public struct SDGNaviFilterChip: View {
  /// 컴포넌트 디자인 가이드 버전입니다.
  public static let version = "2.4.63"

  /// Figma의 Background Color에 대응하는 칩 배경입니다.
  public enum ChipBackground: Equatable {
    case white
    case lightGray

    fileprivate var color: Color {
      switch self {
      case .white: .neutral0
      case .lightGray: .neutral50
      }
    }
  }

  /// 적용한 필터 한 항목의 문구와 건수 표시를 구성합니다.
  public struct Filter: Equatable, Identifiable {
    public let id: String
    public let title: String
    /// 기존 `count` 초기화에 전달한 값입니다. 건수 문구로 초기화하면 0입니다.
    public let count: Int
    public let countText: String?
    public let showCount: Bool
    public let backgroundColor: ChipBackground?

    /// 이전 호출과 동일하게 `count`가 2 이상일 때 값 앞에 `+`를 표시합니다.
    /// - Parameters:
    ///   - id: 필터 삭제 콜백에 전달할 식별자입니다.
    ///   - title: Figma의 Label입니다. 16자를 넘으면 말줄임표를 붙입니다.
    ///   - count: 기존 건수 표시 값입니다.
    public init(id: String, title: String, count: Int) {
      self.id = id
      self.title = title
      self.count = count
      self.countText = count >= 2 ? "+\(count)" : nil
      self.showCount = true
      self.backgroundColor = nil
    }

    /// Label과 Count를 각각 전달해 필터의 표시 문구를 구성합니다.
    /// - Parameters:
    ///   - id: 필터 삭제 콜백에 전달할 식별자입니다.
    ///   - label: Figma의 Label입니다. 16자를 넘으면 말줄임표를 붙입니다.
    ///   - countText: Figma의 Count입니다. `+1`처럼 표시할 문구를 그대로 전달합니다.
    ///   - showCount: Figma의 Show Count입니다. `false`이면 문구를 숨깁니다.
    ///   - backgroundColor: 칩 배경입니다. 생략하면 바 배경에 맞춘 색을 사용합니다.
    public init(
      id: String,
      label: String,
      countText: String?,
      showCount: Bool = true,
      backgroundColor: ChipBackground? = nil
    ) {
      self.id = id
      self.title = label
      self.count = 0
      self.countText = countText
      self.showCount = showCount
      self.backgroundColor = backgroundColor
    }

    fileprivate var text: String {
      let label = title.count > 16 ? String(title.prefix(16)) + "..." : title
      return label + (showCount ? countText ?? "" : "")
    }
  }

  public let filters: [Filter]
  public var backgroundColor: Color
  public let showRefresh: Bool
  public let refreshBackgroundColor: ChipBackground?
  public var refresh: () -> Void
  public var remove: (String) -> Void

  private var filterBackgroundColor: Color {
    backgroundColor == .neutral0 ? .neutral50 : .neutral0
  }

  /// 흰색 초기화 칩을 항상 표시하는 기존 필터 바 초기화입니다.
  /// - Parameters:
  ///   - filters: 적용된 필터를 표시 순서대로 전달합니다.
  ///   - backgroundColor: 필터 바 배경입니다. 생략하면 Neutral/50을 사용합니다.
  ///   - refresh: 초기화 칩을 누르면 실행합니다.
  ///   - remove: 삭제 아이콘을 누른 필터의 `id`를 전달합니다.
  public init(
    filters: [Filter],
    backgroundColor: Color? = nil,
    refresh: @escaping () -> Void,
    remove: @escaping (String) -> Void
  ) {
    self.init(
      filters: filters,
      backgroundColor: backgroundColor,
      showRefresh: true,
      refreshBackgroundColor: .white,
      refresh: refresh,
      remove: remove
    )
  }

  /// 초기화 칩의 표시 여부와 배경을 선택해 필터 바를 구성합니다.
  /// - Parameters:
  ///   - filters: 적용된 필터를 표시 순서대로 전달합니다.
  ///   - backgroundColor: 필터 바 배경입니다. 생략하면 Neutral/50을 사용합니다.
  ///   - showRefresh: Figma의 Show Refresh입니다. `false`이면 초기화 칩을 숨깁니다.
  ///   - refreshBackgroundColor: 초기화 칩 배경입니다. 생략하면 바 배경에 맞춘 색을 사용합니다.
  ///   - refresh: 초기화 칩을 누르면 실행합니다.
  ///   - remove: 삭제 아이콘을 누른 필터의 `id`를 전달합니다.
  public init(
    filters: [Filter],
    backgroundColor: Color? = nil,
    showRefresh: Bool,
    refreshBackgroundColor: ChipBackground? = nil,
    refresh: @escaping () -> Void,
    remove: @escaping (String) -> Void
  ) {
    self.filters = filters
    self.backgroundColor = backgroundColor ?? .neutral50
    self.showRefresh = showRefresh
    self.refreshBackgroundColor = refreshBackgroundColor
    self.refresh = refresh
    self.remove = remove
  }

  public var body: some View {
    ScrollView(.horizontal) {
      HStack(spacing: 10) {
        if showRefresh {
          refreshButton
        }

        ForEach(filters) { filter in
          filterChip(filter)
        }
      }
      .padding(.horizontal, 16)
      .frame(height: 24)
    }
    .background(backgroundColor)
    .scrollIndicators(.hidden)
  }

  private var refreshButton: some View {
    Button(action: refresh) {
      Image(sdg: .icCommonRefresh)
        .resizable()
        .renderingMode(.template)
        .foregroundStyle(.neutral400)
        .frame(width: 20, height: 20)
        .padding(2)
        .background(refreshBackgroundColor?.color ?? filterBackgroundColor)
        .cornerRadius(8)
    }
  }

  private func filterChip(_ filter: Filter) -> some View {
    HStack(spacing: SDGSpacing.spacing4) {
      Text(filter.text)
        .lineLimit(1)
        .typo(.body2_R, .neutral500)

      Button {
        remove(filter.id)
      } label: {
        SDG.Image.icCommonX.image
          .resizable()
          .renderingMode(.template)
          .foregroundStyle(.neutral300)
          .frame(width: 14, height: 14)
          .padding(4)
          .contentShape(Rectangle())
      }
    }
    .frame(height: 24)
    .padding(.leading, SDGSpacing.spacing8)
    .padding(.trailing, SDGSpacing.spacing4)
    .background(filter.backgroundColor?.color ?? filterBackgroundColor)
    .cornerRadius(8)
  }
}

#Preview {
  SDGNaviFilterChip(
    filters: [
      .init(id: "group", label: "영업팀", countText: "+1", backgroundColor: .white)
    ],
    showRefresh: true,
    refreshBackgroundColor: .white,
    refresh: {},
    remove: { _ in }
  )
}
