//
//  SDGBasicHistoryModel.swift
//  ShoplDesignGuide
//
//  Created by dino on 12/17/26.
//

import SwiftUI

/// Basic History 한 행의 데이터와 표시 설정입니다. 상세 박스 안의 뷰 타입과 무관하게 사용합니다.
/// 각 Show 설정은 독립적이며, 껐다가 다시 켜면 모델에 보관된 값을 표시합니다.
public struct SDGBasicHistoryModel: Equatable {
  /// History Timeline의 Position입니다. First는 단독 이력, Top은 여러 이력 중 첫 행입니다.
  public enum Position: Equatable {
    case first
    case top
    case middle
    case bottom

    // Custom History의 위치 타입은 단독 행을 solo, 목록의 첫 행을 first로 구분합니다.
    var positionType: HistoryPositionType {
      switch self {
      case .first: .solo
      case .top: .first
      case .middle: .middle
      case .bottom: .last
      }
    }
  }

  /// History User Info에서 사용할 아바타 데이터와 텍스트, 표시 설정입니다.
  public struct UserInfo: Equatable {
    /// Basic은 이름과 보조 정보를, Simple은 이름만 표시합니다.
    public enum `Type`: Equatable {
      case basic
      case simple
    }

    public var type: `Type`
    public var background: Bool
    public var userName: String
    public var subData: String
    public let userId: String
    public let imageURL: URL?
    public var ic: Image?

    /// - Parameters:
    ///   - type: Basic은 Small(30pt), Simple은 XSmall(24pt) 아바타를 사용합니다.
    ///   - background: Background가 Yes이면 배경과 내부 여백을 함께 표시합니다.
    ///   - userName: User Name입니다. 한 줄을 넘으면 말줄임합니다.
    ///   - subData: Basic에만 표시하는 한 줄 보조 정보입니다. 생략하면 빈 문자열입니다.
    ///   - userId: 아바타를 누르면 호출부에 전달하는 사용자 식별자입니다.
    ///   - imageURL: 얼굴 이미지 주소입니다. nil이면 아바타의 기본 이미지를 사용합니다.
    ///   - ic: 아바타 우측 하단 아이콘입니다. 생략하면 뱃지를 추가하지 않습니다.
    public init(
      type: `Type`,
      background: Bool,
      userName: String,
      subData: String = "",
      userId: String,
      imageURL: URL?,
      ic: Image? = nil
    ) {
      self.type = type
      self.background = background
      self.userName = userName
      self.subData = subData
      self.userId = userId
      self.imageURL = imageURL
      self.ic = ic
    }

    var avatar: SDGAvatar.Model {
      .init(
        userId: userId,
        imageURL: imageURL,
        size: type == .basic ? .s : .xs,
        showFace: true,
        showIc: true,
        showOutline: false,
        showRetry: false,
        ic: ic
      )
    }
  }

  public var position: Position
  public var dotColor: SDG.Color
  public var header: SDGHistoryHeader.Model
  public var showHistoryMainText: Bool
  public var mainText: String?
  public var showHistoryStatus: Bool
  public var status: String?
  public var showHistoryUserInfo: Bool
  public var userInfo: UserInfo?
  public var showHistoryBodyItem: Bool
  public var showBodyDetailLabel: Bool
  public var bodyDetailLabel: String?

  /// Show 설정은 기본적으로 켜져 있고, 데이터나 상세 콘텐츠를 생략한 영역은 여백 없이 숨깁니다.
  /// - Parameters:
  ///   - position: 타임라인의 연결 위치입니다.
  ///   - dotColor: 타임라인 점의 색상입니다. 기본값은 Neutral/300입니다.
  ///   - header: 항상 표시하는 Only Text 헤더입니다.
  ///   - showHistoryMainText: History Main Text 표시 여부입니다.
  ///   - mainText: 이력의 주요 내용입니다.
  ///   - showHistoryStatus: History Status 표시 여부입니다.
  ///   - status: 왼쪽 아이콘과 함께 표시하는 상태 문구입니다.
  ///   - showHistoryUserInfo: History User Info 표시 여부입니다.
  ///   - userInfo: 이력을 기록한 사용자의 정보입니다.
  ///   - showHistoryBodyItem: 상세 박스와 라벨 전체의 표시 여부입니다.
  ///   - showBodyDetailLabel: 상세 박스 안에서 라벨만 표시하거나 숨깁니다.
  ///   - bodyDetailLabel: 상세 콘텐츠 위에 표시할 문구입니다.
  public init(
    position: Position,
    dotColor: SDG.Color = .neutral300,
    header: SDGHistoryHeader.Model,
    showHistoryMainText: Bool = true,
    mainText: String? = nil,
    showHistoryStatus: Bool = true,
    status: String? = nil,
    showHistoryUserInfo: Bool = true,
    userInfo: UserInfo? = nil,
    showHistoryBodyItem: Bool = true,
    showBodyDetailLabel: Bool = true,
    bodyDetailLabel: String? = nil
  ) {
    self.position = position
    self.dotColor = dotColor
    self.header = header
    self.showHistoryMainText = showHistoryMainText
    self.mainText = mainText
    self.showHistoryStatus = showHistoryStatus
    self.status = status
    self.showHistoryUserInfo = showHistoryUserInfo
    self.userInfo = userInfo
    self.showHistoryBodyItem = showHistoryBodyItem
    self.showBodyDetailLabel = showBodyDetailLabel
    self.bodyDetailLabel = bodyDetailLabel
  }
}
