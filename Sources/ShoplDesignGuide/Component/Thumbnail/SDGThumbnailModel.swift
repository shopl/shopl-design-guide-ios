//
//  SDGThumbnailModel.swift
//  ShoplDesignGuide
//
//  Created by dino on 12/18/26.
//

import Foundation
import SwiftUI

extension SDGThumbnail {
  /// 사진이나 동영상의 미리보기 이미지입니다. 동영상은 호출부가 준비한 정지 이미지를 사용합니다.
  public enum Source: Equatable {
    case url(URL)
    case image(Image)
    case data(Data)
  }

  /// Figma의 State입니다. 호출부가 표시 상태와 재시도 결과를 관리합니다.
  public enum State: Equatable {
    /// 이미지를 채워 표시합니다. 다운로드나 디코딩에 실패해도 이 상태에서 플레이스홀더를 표시합니다.
    case `default`(Source)
    /// 재시도 아이콘만 표시합니다.
    case retry
    /// 표시할 이미지가 없을 때 사진 아이콘만 표시합니다.
    case empty
  }

  /// Figma의 Thumbnail Left ic Bg에 설정할 아이콘과 색상입니다.
  public struct LeftIc: Equatable {
    public let icon: SDG.Image
    public let iconColor: Color
    public let backgroundColor: Color

    /// - Parameters:
    ///   - icon: Icon 속성으로 교체할 14×14pt SDG 아이콘입니다.
    ///   - iconColor: 아이콘에 적용할 색상입니다.
    ///   - backgroundColor: 아이콘 뒤의 16×16pt 원형 배경색입니다.
    public init(icon: SDG.Image, iconColor: Color, backgroundColor: Color) {
      self.icon = icon
      self.iconColor = iconColor
      self.backgroundColor = backgroundColor
    }
  }

  /// 썸네일 한 건의 상태와 독립적인 아이콘 표시 설정입니다.
  /// Retry와 Empty에서는 설정을 유지하고 Default로 돌아오면 현재 설정을 적용합니다.
  public struct Model: Equatable {
    public var state: State
    public var showClearIc: Bool
    public var showLeftIc: Bool
    public var showPlayIc: Bool
    public var leftIc: LeftIc?
    public var playIcColor: Color

    /// - Parameters:
    ///   - state: 이미지 원본을 포함한 Default 또는 이미지가 필요 없는 Retry, Empty입니다.
    ///   - showClearIc: Show Clear ic에 대응하며 우측 상단 삭제 아이콘의 표시 여부입니다.
    ///   - showLeftIc: Show Left ic에 대응하며 `true`이고 `leftIc`가 있으면 좌측 상단에 표시합니다.
    ///   - showPlayIc: Show Play ic에 대응하며 동영상의 중앙 재생 표시 여부입니다.
    ///   - leftIc: 좌측 아이콘과 색상입니다. 생략하면 아이콘과 터치 영역을 표시하지 않습니다.
    ///   - playIcColor: 재생 아이콘의 색상입니다. 기본값은 `neutral0`입니다.
    public init(
      state: State,
      showClearIc: Bool,
      showLeftIc: Bool,
      showPlayIc: Bool,
      leftIc: LeftIc? = nil,
      playIcColor: Color = .neutral0
    ) {
      self.state = state
      self.showClearIc = showClearIc
      self.showLeftIc = showLeftIc
      self.showPlayIc = showPlayIc
      self.leftIc = leftIc
      self.playIcColor = playIcColor
    }
  }
}
