//
//  SDGBodyFilterChip.swift
//  ShoplDesignGuide
//
//  Created by dino on 12/24/26.
//

import SwiftUI

/// 콘텐츠 영역에서 선택 가능한 필터 조건을 가로 스크롤 Chip으로 표시합니다.
public struct SDGBodyFilterChip: View {
  /// 컴포넌트 디자인 가이드 버전입니다.
  public static let version = "2.4.64"

  /// Body Filter Chip의 필터 구성과 Show Refresh 설정입니다.
  public struct Model: Equatable {
    public let filters: [SDGBodyFilterChipElement.Model]
    public let showRefresh: Bool

    /// - Parameters:
    ///   - filters: 표시할 순서대로 구성한 필터입니다. 각 필터의 id는 고유해야 합니다.
    ///   - showRefresh: Figma의 Show Refresh입니다. 적용된 필터가 있을 때 true로 지정하며, 기본값은 false입니다.
    public init(
      filters: [SDGBodyFilterChipElement.Model],
      showRefresh: Bool = false
    ) {
      self.filters = filters
      self.showRefresh = showRefresh
    }
  }

  private let model: Model
  private let onRefresh: (() -> Void)?
  private let onTap: (String) -> Void

  private let height: CGFloat = 32
  private let refreshIconSize: CGFloat = 24
  private let outlineWidth: CGFloat = 1

  /// - Parameters:
  ///   - model: 표시할 필터와 초기화 버튼 노출 여부입니다. 필터 선택 상태와 노출 여부는 호출부가 관리합니다.
  ///   - onRefresh: 초기화 버튼을 눌렀을 때 호출합니다. 생략하면 버튼을 눌러도 이벤트가 발생하지 않습니다.
  ///   - onTap: 필터를 눌렀을 때 해당 필터의 id를 전달합니다.
  ///
  /// 좌우 여백은 호출부에서 설정합니다.
  public init(
    model: Model,
    onRefresh: (() -> Void)? = nil,
    onTap: @escaping (String) -> Void
  ) {
    self.model = model
    self.onRefresh = onRefresh
    self.onTap = onTap
  }

  public var body: some View {
    ScrollView(.horizontal) {
      HStack(spacing: SDGSpacing.spacing8.rawValue) {
        if model.showRefresh {
          refreshChip
        }

        ForEach(model.filters) { filter in
          SDGBodyFilterChipElement(model: filter) {
            onTap(filter.id)
          }
        }
      }
    }
    .scrollIndicators(.hidden)
    .frame(height: height)
  }

  private var refreshChip: some View {
    let shape = RoundedRectangle(cornerRadius: SDGCornerRadius.radius16.rawValue)

    return Button {
      onRefresh?()
    } label: {
      Image(sdg: .icCommonRefresh)
        .resizable()
        .renderingMode(.template)
        .foregroundStyle(Color.neutral700)
        .frame(width: refreshIconSize, height: refreshIconSize)
        .frame(width: height, height: height)
        .background(Color.neutral0, in: shape)
        .overlay {
          shape.strokeBorder(Color.neutral250, lineWidth: outlineWidth)
        }
    }
    .buttonStyle(NoTapAnimationButtonStyle())
  }
}

#Preview {
  VStack(alignment: .leading, spacing: 16) {
    SDGBodyFilterChip(
      model: .init(filters: [
        .init(id: "a", label: "필터유형A"),
        .init(id: "b", label: "필터유형B"),
        .init(id: "c", label: "필터유형C")
      ]),
      onTap: { _ in }
    )

    SDGBodyFilterChip(
      model: .init(
        filters: [
          .init(id: "a", label: "필터유형A", state: .selected),
          .init(id: "b", label: "필터유형B", count: "+3", showCount: true, state: .selected),
          .init(id: "c", label: "필터명 최대 길이를 넘는 긴 텍스트 예시")
        ],
        showRefresh: true
      ),
      onRefresh: { },
      onTap: { _ in }
    )
  }
  .padding(.horizontal, 16)
}
