//
//  SDGHistoryHeader.swift
//  shopl-design-guide-ios
//
//  Created by Jerry on 5/28/25.
//

import SwiftUI

/// Basic History에서 일시나 범주를 표시하는 Only Text 헤더입니다.
/// 타임라인의 점과 첫 줄이 정렬되도록 상하에 18pt의 여백을 둡니다.
public struct SDGHistoryHeader: View {
  /// 이 컴포넌트에 적용된 디자인 가이드 버전입니다.
  public static let version = "2.5.68"

  /// Only Text 헤더에서 사용할 수 있는 Font Weight입니다.
  public enum FontWeight: Equatable {
    case normal
    case bold
  }

  /// History Header의 문구와 텍스트 스타일입니다.
  public struct Model: Equatable {
    public var text: String
    public var fontWeight: FontWeight
    public var color: SDG.Color

    /// - Parameters:
    ///   - text: 이력이 발생한 일시나 범주를 나타내는 문구입니다.
    ///   - fontWeight: Normal은 Body2-R, Bold는 Body2-SB로 표시합니다.
    ///   - color: 헤더 문구의 색상입니다. 기본값은 Neutral/400입니다.
    public init(text: String, fontWeight: FontWeight, color: SDG.Color = .neutral400) {
      self.text = text
      self.fontWeight = fontWeight
      self.color = color
    }
  }

  private let model: Model

  /// - Parameters:
  ///   - model: 헤더 문구와 굵기, 색상입니다.
  public init(model: Model) {
    self.model = model
  }

  public var body: some View {
    Text(model.text)
      .typo(model.fontWeight == .bold ? .body2_SB : .body2_R, model.color)
      .fixedSize(horizontal: false, vertical: true)
      .frame(maxWidth: .infinity, minHeight: 20, alignment: .leading)
      .padding(.vertical, .spacing18)
  }
}

#Preview("History Header") {
  VStack(spacing: 0) {
    SDGHistoryHeader(model: .init(text: "2026.12.17 09:00", fontWeight: .normal))
    SDGHistoryHeader(model: .init(text: "2026.12.17 10:30", fontWeight: .bold))
  }
  .padding(.horizontal, .spacing16)
}
