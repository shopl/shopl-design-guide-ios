//
//  HistoryPositionType.swift
//  ShoplDesignGuide
//
//  Created by Jerry on 8/14/25.
//

/// Custom History의 기존 위치입니다. 목록의 첫 행은 `first`, 단독 이력은 `solo`입니다.
@available(*, deprecated, message: "SDGHistoryPositionType을 사용하세요. 기존 .solo는 .first, .first는 .top, .last는 .bottom에 해당합니다.")
public enum HistoryPositionType: Equatable, Decodable, Sendable {
  case first, middle, last, solo

  var position: SDGHistoryPositionType {
    switch self {
    case .solo: .first
    // 기존 first는 목록의 첫 행이므로 아래 연결선이 있는 top에 대응합니다.
    case .first: .top
    case .middle: .middle
    case .last: .bottom
    }
  }
}

