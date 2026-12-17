//
//  SDGHistoryTimeline.swift
//  ShoplDesignGuide
//
//  Created by dino on 12/17/26.
//

import SwiftUI

/// Basic History와 Custom History에서 행 높이에 맞춰 연결선과 점을 그립니다.
struct SDGHistoryTimeline: View {
  let positionType: HistoryPositionType
  let dotColor: SDG.Color

  var body: some View {
    VStack(spacing: .spacing4) {
      Rectangle()
        .fill(positionType.firstFooterColor)
        .frame(width: 1, height: 20)

      Circle()
        .fill(dotColor.color)
        .frame(width: 8, height: 8)

      Rectangle()
        .fill(positionType.secondFooterColor)
        .frame(width: 1)
        .frame(maxHeight: .infinity)
    }
    .frame(width: 16)
    .accessibilityHidden(true)
    .allowsHitTesting(false)
  }
}
