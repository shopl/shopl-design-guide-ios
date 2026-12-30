//
//  SDGBasicHistory.swift
//  ShoplDesignGuide
//
//  Created by dino on 12/17/26.
//  Figma: https://www.figma.com/design/qWVshatQ9eqoIn4fdEZqWy/SDG?node-id=21855-1255
//

import SwiftUI

/// 타임라인에 헤더와 선택적인 본문을 표시하는 Basic History 한 행입니다.
/// 메인 텍스트, 상태, 사용자 정보, 상세 박스 순으로 배치하며 박스 내부 콘텐츠만 교체할 수 있습니다.
/// 타임라인의 연결선은 모델의 Position에 따라 표시합니다.
public struct SDGBasicHistory<Detail: View>: View {
  /// 이 템플릿에 적용된 디자인 가이드 버전입니다.
  public static var version: String { "2.5.68" }

  private let model: SDGBasicHistoryModel
  private let avatarAction: (String) -> Void
  private let detail: Detail?

  /// 상세 박스가 있는 이력 행을 생성합니다. 표시 설정과 데이터는 호출부가 관리합니다.
  /// - Parameters:
  ///   - model: 위치, 헤더와 본문의 데이터 및 표시 설정입니다.
  ///   - avatarAction: 일반 상태에서 아바타를 누르면 사용자 ID를 전달합니다. 생략하면 추가 동작이 없습니다.
  ///   - detail: History Body Detail의 라벨 아래에 넣을 콘텐츠입니다.
  ///     showHistoryBodyItem이 꺼져 있으면 콘텐츠를 생성하지 않고 박스 전체를 숨깁니다.
  public init(
    model: SDGBasicHistoryModel,
    avatarAction: @escaping (String) -> Void = { _ in },
    @ViewBuilder detail: () -> Detail
  ) {
    self.model = model
    self.avatarAction = avatarAction
    self.detail = model.showHistoryBodyItem ? detail() : nil
  }

  /// 상세 콘텐츠를 생략하면 라벨과 박스를 함께 숨깁니다. 본문이 전부 비면 헤더만 표시합니다.
  /// - Parameters:
  ///   - model: 위치, 헤더와 본문의 데이터 및 표시 설정입니다.
  ///   - avatarAction: 일반 상태에서 아바타를 누르면 사용자 ID를 전달합니다. 생략하면 추가 동작이 없습니다.
  public init(
    model: SDGBasicHistoryModel,
    avatarAction: @escaping (String) -> Void = { _ in }
  ) where Detail == EmptyView {
    self.model = model
    self.avatarAction = avatarAction
    self.detail = nil
  }

  public var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      SDGHistoryHeader(model: model.header)
      historyBody
    }
    .padding(.leading, .spacing32)
    .overlay(alignment: .topLeading) {
      SDGHistoryTimeline(position: model.position, dotColor: model.dotColor)
    }
  }

  @ViewBuilder
  private var historyBody: some View {
    let mainText = model.showHistoryMainText ? model.mainText : nil
    let status = model.showHistoryStatus ? model.status : nil
    let userInfo = model.showHistoryUserInfo ? model.userInfo : nil
    let hasSummary = mainText != nil || status != nil || userInfo != nil

    if hasSummary || detail != nil {
      VStack(alignment: .leading, spacing: .spacing8) {
        if hasSummary {
          VStack(alignment: .leading, spacing: .spacing10) {
            if let mainText {
              // Main Text는 디자인 검토에서 확인한 Figma 인스턴스의 토큰을 따릅니다.
              Text(mainText)
                .typo(.body1_R, .neutral700)
                .fixedSize(horizontal: false, vertical: true)
                .frame(minHeight: SDG.Typography.body1_R.lineHeight)
            }

            if let status {
              SDGIconLabel(
                size: .medium(isBold: false),
                spacing: .four,
                leftImage: Image(sdg: .icCommonCircleS),
                title: status,
                imageForegroundColor: .neutral700,
                titleColor: .neutral700
              )
            }

            if let userInfo {
              historyUserInfo(userInfo)
            }
          }
        }

        if let detail {
          historyBodyDetail(detail)
        }
      }
      .padding(.bottom, .spacing20)
    }
  }

  private func historyUserInfo(_ info: SDGBasicHistoryModel.UserInfo) -> some View {
    HStack(spacing: .spacing8) {
      SDGAvatar(model: info.avatar, action: avatarAction)

      VStack(alignment: .leading, spacing: 0) {
        Text(info.userName)
          .typo(.body2_R, .neutral700)
          .frame(height: SDG.Typography.body2_R.lineHeight)

        if info.type == .basic {
          Text(info.subData)
            .typo(.body3_R, .neutral500)
            .frame(height: SDG.Typography.body3_R.lineHeight)
        }
      }
      .lineLimit(1)
      .truncationMode(.tail)
      .frame(maxWidth: .infinity, alignment: .leading)
    }
    .applyIf(info.background) {
      $0.padding(.horizontal, .spacing12)
        .padding(.vertical, .spacing10)
        .background(Color.neutral50)
        .cornerRadius(.radius12)
    }
  }

  private func historyBodyDetail(_ detail: Detail) -> some View {
    VStack(alignment: .leading, spacing: .spacing16) {
      if model.showBodyDetailLabel, let label = model.bodyDetailLabel {
        Text(label)
          .typo(.body3_R, .neutral600)
          .frame(minHeight: SDG.Typography.body3_R.lineHeight)
      }

      detail
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding(.spacing10)
    .overlay {
      RoundedRectangle(cornerRadius: SDGCornerRadius.radius12.rawValue)
        .strokeBorder(Color.neutral150, lineWidth: 1)
        .allowsHitTesting(false)
    }
  }
}

#Preview("Basic History") {
  VStack(spacing: 0) {
    SDGBasicHistory(
      model: .init(
        position: .top,
        header: .init(text: "2026.12.17 09:00", fontWeight: .normal),
        mainText: "보고서 제출",
        status: "검토 대기",
        userInfo: .init(
          type: .basic, background: true, userName: "김민지", subData: "영업팀",
          userId: "user1", imageURL: nil
        ),
        bodyDetailLabel: "제출 내용"
      )
    ) {
      Text("매장 점검을 마쳤습니다.").typo(.body2_R, .neutral700)
    }

    SDGBasicHistory(
      model: .init(
        position: .bottom,
        header: .init(text: "2026.12.17 10:30", fontWeight: .bold),
        mainText: "검토 완료",
        userInfo: .init(
          type: .simple, background: false, userName: "박준수",
          userId: "user2", imageURL: nil
        )
      )
    )
  }
  .padding(.horizontal, .spacing16)
}
