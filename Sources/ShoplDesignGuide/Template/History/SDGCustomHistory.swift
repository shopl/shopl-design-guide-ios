//
//  SDGCustomHistory.swift
//  shopl-design-guide-ios
//
//  Created by kai on 9/23/26.
//  Figma: https://www.figma.com/design/qWVshatQ9eqoIn4fdEZqWy/SDG?node-id=22986-3555&m=dev
//

import SwiftUI

/// 이력 행의 타임라인 옆에 호출부가 구성한 헤더와 선택적 본문을 표시합니다.
/// 타임라인의 Position을 지정하거나 목록의 인덱스와 항목 수로 결정할 수 있습니다.
public struct SDGCustomHistory<Header: View, Content: View>: View {
  /// 이 템플릿에 적용된 디자인 가이드 버전입니다.
  public static var version: String { "2.3.46" }

  private let position: SDGHistoryPositionType
  private let dotColor: SDG.Color
  private let headerArea: Header
  private let bodyArea: Content
  private let hasBody: Bool

  /// 헤더와 본문이 있는 이력을 생성하고 목록의 인덱스에서 Position을 계산합니다.
  /// - Parameters:
  ///   - index: 0부터 시작하는 목록 인덱스입니다. 범위를 벗어나면 단독 이력으로 표시합니다.
  ///   - totalCount: 목록의 항목 수입니다. 1 이하이면 단독 이력으로 표시합니다.
  ///   - dotColor: 타임라인 점의 색상입니다. 기본값은 Neutral/300입니다.
  ///   - headerArea: 항상 표시할 헤더입니다.
  ///   - bodyArea: 헤더 아래에 표시할 본문입니다.
  public init(
    index: Int,
    totalCount: Int,
    dotColor: SDG.Color = .neutral300,
    @ViewBuilder headerArea: () -> Header,
    @ViewBuilder bodyArea: () -> Content
  ) {
    self.init(
      position: Self.position(index: index, totalCount: totalCount),
      dotColor: dotColor,
      headerArea: headerArea,
      bodyArea: bodyArea
    )
  }

  /// 헤더만 있는 이력을 생성하고 목록의 인덱스에서 Position을 계산합니다.
  /// - Parameters:
  ///   - index: 0부터 시작하는 목록 인덱스입니다. 범위를 벗어나면 단독 이력으로 표시합니다.
  ///   - totalCount: 목록의 항목 수입니다. 1 이하이면 단독 이력으로 표시합니다.
  ///   - dotColor: 타임라인 점의 색상입니다. 기본값은 Neutral/300입니다.
  ///   - headerArea: 항상 표시할 헤더입니다.
  public init(
    index: Int,
    totalCount: Int,
    dotColor: SDG.Color = .neutral300,
    @ViewBuilder headerArea: () -> Header
  ) where Content == EmptyView {
    self.init(
      position: Self.position(index: index, totalCount: totalCount),
      dotColor: dotColor,
      headerArea: headerArea
    )
  }

  private static func position(index: Int, totalCount: Int) -> SDGHistoryPositionType {
    guard totalCount > 1, index >= 0, index < totalCount else {
      return .first
    }
    if index == 0 { return .top }
    if index == totalCount - 1 { return .bottom }
    return .middle
  }

  /// Position을 직접 지정하고 헤더와 본문을 표시합니다.
  /// - Parameters:
  ///   - position: History Timeline의 Position입니다. First는 단독 이력, Top은 목록의 첫 행입니다.
  ///   - dotColor: 타임라인 점의 색상입니다. 기본값은 Neutral/300입니다.
  ///   - headerArea: 항상 표시할 헤더입니다.
  ///   - bodyArea: 헤더 아래에 표시할 본문입니다.
  public init(
    position: SDGHistoryPositionType,
    dotColor: SDG.Color = .neutral300,
    @ViewBuilder headerArea: () -> Header,
    @ViewBuilder bodyArea: () -> Content
  ) {
    self.position = position
    self.dotColor = dotColor
    self.headerArea = headerArea()
    self.bodyArea = bodyArea()
    self.hasBody = true
  }

  /// Position을 직접 지정하고 헤더만 표시합니다.
  /// - Parameters:
  ///   - position: History Timeline의 Position입니다. First는 단독 이력, Top은 목록의 첫 행입니다.
  ///   - dotColor: 타임라인 점의 색상입니다. 기본값은 Neutral/300입니다.
  ///   - headerArea: 항상 표시할 헤더입니다.
  public init(
    position: SDGHistoryPositionType,
    dotColor: SDG.Color = .neutral300,
    @ViewBuilder headerArea: () -> Header
  ) where Content == EmptyView {
    self.position = position
    self.dotColor = dotColor
    self.headerArea = headerArea()
    self.bodyArea = EmptyView()
    self.hasBody = false
  }

  /// 기존 위치의 연결선대로 헤더와 본문을 표시합니다.
  @available(*, deprecated, message: "position:을 사용하세요. 기존 .solo는 .first, .first는 .top, .last는 .bottom에 해당합니다.")
  public init(
    positionType: HistoryPositionType,
    dotColor: SDG.Color = .neutral300,
    @ViewBuilder headerArea: () -> Header,
    @ViewBuilder bodyArea: () -> Content
  ) {
    self.init(position: positionType.position, dotColor: dotColor, headerArea: headerArea, bodyArea: bodyArea)
  }

  /// 기존 위치의 연결선대로 헤더만 표시합니다.
  @available(*, deprecated, message: "position:을 사용하세요. 기존 .solo는 .first, .first는 .top, .last는 .bottom에 해당합니다.")
  public init(
    positionType: HistoryPositionType,
    dotColor: SDG.Color = .neutral300,
    @ViewBuilder headerArea: () -> Header
  ) where Content == EmptyView {
    self.init(position: positionType.position, dotColor: dotColor, headerArea: headerArea)
  }

  public var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      VStack(alignment: .leading, spacing: 0) {
        headerArea
      }
      .padding(.vertical, .spacing18)
      if hasBody {
        bodyArea
          .padding(.bottom, .spacing20)
      }
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding(.leading, .spacing32)
    .overlay(alignment: .topLeading) {
      SDGHistoryTimeline(position: position, dotColor: dotColor)
    }
  }
}

#Preview("결재선 · 승인 / 반려 / 협조") {
  let positions: [SDGHistoryPositionType] = [.top, .middle, .bottom]
  ScrollView {
    VStack(spacing: 0) {
      ForEach(positions.indices, id: \.self) { index in
        SDGCustomHistory(
          position: positions[index],
          dotColor: index == 2 ? .neutral700 : .neutral300
        ) {
          VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 4) {
              Text("\(index + 1)단계")
                .typo(.body1_SB, .neutral700)
              SDGBoxBadge(
                text: index == 2 ? "협조" : "승인",
                type: .solid(.init(backgroundColor: .neutral150, textColor: .neutral600))
              )
              Spacer()
              Image(sdg: .icCommonNextS)
                .resizable().frame(width: 14, height: 14)
            }
            if index == 1 {
              Text("추가 설명이 포함된 Header")
                .typo(.body2_R, .neutral400)
            }
          }
         // .padding(.vertical, index == 1 ? 12 : 0)
        } bodyArea: {
          VStack(alignment: .leading, spacing: 8) {
            if index != 1 {
              Text("전원 승인 필요")
                .typo(.body3_SB, .neutral600)
            }
            VStack(alignment: .leading, spacing: 8) {
              HStack(spacing: 8) {
                SDGAvatar(
                  type: .round,
                  model: .init(userId: "preview", imageURL: nil, roleType: .leader),
                  size: .xs,
                  action: { _ in }
                )
                Text("직원명 +2").typo(.body2_R, .neutral700)
                Spacer()
                if index < 2 {
                  SDGCapsuleBadge(option: .init(
                    style: .solid, size: .xsmall,
                    title: index == 0 ? "승인" : "반려",
                    titleColor: .neutral0,
                    backgroundColor: index == 0 ? .primary300 : .red300
                  ), action: {})
                } else {
                  Image(sdg: .icCommonNextS)
                    .resizable().frame(width: 14, height: 14)
                }
              }
              if index == 1 {
                Text("사유: 누락된 점검 내용을 보완해 주세요.")
                  .typo(.body3_R, .neutral500)
              }
            }
            .padding(12)
            .background(index == 0 ? Color.primary300.opacity(0.1)
              : index == 1 ? Color.red300.opacity(0.1) : Color.neutral50)
            .cornerRadius(12)
          }
        }
      }
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 8)
    .background(Color.neutral0)
    .cornerRadius(20)
    .padding(16)
  }
  .background(Color.neutral100)
}
