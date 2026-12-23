//
//  SDGThumbnail.swift
//  ShoplDesignGuide
//
//  Created by dino on 12/18/26.
//

import Foundation
import SwiftUI
import UIKit

import Kingfisher

/// 첨부 영역의 사진이나 동영상 한 건을 가용 너비에 맞는 정사각형으로 표시합니다.
/// 호출부가 이미지 선택, 삭제, 좌측 아이콘 동작과 URL 이미지 실패 및 재시도에 따른 상태 변경을 담당합니다.
public struct SDGThumbnail: View {
  /// 이 컴포넌트에 적용된 디자인 가이드 버전입니다.
  public static let version = "2.5.67"

  private enum Constants {
    static let radius = SDGCornerRadius.radius12.rawValue
    static let borderWidth: CGFloat = 1
    static let touchSize: CGFloat = 24
    static let indicatorSize: CGFloat = 20
    static let leftBackgroundSize: CGFloat = 16
    static let iconSize: CGFloat = 14
  }

  private let model: Model
  private let onThumbnailTapped: (() -> Void)?
  private let onClear: (() -> Void)?
  private let onLeftIcTapped: (() -> Void)?
  private let onImageLoadFailure: ((URL) -> Void)?
  private let onRetry: (() -> Void)?

  /// 콜백을 생략해도 모델에 지정한 아이콘은 표시합니다. Empty에는 탭 동작이 없습니다.
  /// - Parameters:
  ///   - model: 호출부가 관리하는 표시 상태와 아이콘 설정입니다.
  ///   - onThumbnailTapped: Default의 본문이나 재생 표시를 탭하면 호출합니다.
  ///     호출부에서 사진은 이미지 뷰어, 동영상은 시스템 플레이어로 연결합니다.
  ///   - onClear: 우측 상단 24×24pt 영역을 탭하면 본문 선택과 별개로 삭제를 요청합니다.
  ///   - onLeftIcTapped: 좌측 상단 24×24pt 영역을 탭하면 본문 선택과 별개로 호출합니다.
  ///   - onImageLoadFailure: Default의 URL 이미지 로딩이 실패하면 메인 스레드에서 요청한 URL을 전달합니다.
  ///     요청 취소 시에는 호출하지 않으며 기본값은 `nil`입니다. 실패가 늦게 도착할 수 있으므로 표시 상태를
  ///     변경하기 전에 현재 요청을 확인합니다. 같은 URL을 다시 요청하면 호출부에서도 요청을 구분합니다.
  ///     Default 상태에서는 실패 시 플레이스홀더를 표시합니다.
  ///   - onRetry: Retry에서 탭할 때만 호출합니다.
  public init(
    model: Model,
    onThumbnailTapped: (() -> Void)? = nil,
    onClear: (() -> Void)? = nil,
    onLeftIcTapped: (() -> Void)? = nil,
    onImageLoadFailure: ((URL) -> Void)? = nil,
    onRetry: (() -> Void)? = nil
  ) {
    self.model = model
    self.onThumbnailTapped = onThumbnailTapped
    self.onClear = onClear
    self.onLeftIcTapped = onLeftIcTapped
    self.onImageLoadFailure = onImageLoadFailure
    self.onRetry = onRetry
  }

  public var body: some View {
    switch model.state {
    case .default(let source):
      actionContent(onThumbnailTapped) {
        square {
          thumbnailImage(source)
            .scaledToFill()
        }
        .overlay {
          if model.showPlayIc {
            playIndicator
          }
        }
      }
      .overlay(alignment: .topLeading) {
        if model.showLeftIc, let leftIc = model.leftIc {
          iconButton(onLeftIcTapped) {
            leftIcon(leftIc)
          }
        }
      }
      .overlay(alignment: .topTrailing) {
        if model.showClearIc {
          iconButton(onClear) {
            Image(sdg: .icRemoveM)
              .resizable()
              .frame(width: Constants.indicatorSize, height: Constants.indicatorSize)
          }
        }
      }

    case .retry:
      actionContent(onRetry) {
        stateContent(icon: .icCommonRefreshS, color: .neutral500)
      }

    case .empty:
      stateContent(icon: .icCommonPhoto, color: .neutral250)
    }
  }

  private func square<Content: View>(@ViewBuilder content: () -> Content) -> some View {
    let shape = RoundedRectangle(cornerRadius: Constants.radius)
    return Color.clear
      .aspectRatio(1, contentMode: .fit)
      .overlay(content: content)
      .clipShape(shape)
      .overlay {
        shape.strokeBorder(Color.neutral150, lineWidth: Constants.borderWidth)
      }
      .contentShape(shape)
  }

  @ViewBuilder
  private func thumbnailImage(_ source: Source) -> some View {
    switch source {
    case .url(let url):
      KFImage(url)
        .placeholder { Color.neutral150 }
        .onFailure { [onImageLoadFailure] error in
          guard !error.isTaskCancelled else { return }
          switch error {
          case .responseError(reason: .cancelledByDelegate):
            return
          case .responseError(reason: .URLSessionError(let sessionError))
            where (sessionError as? URLError)?.code == .cancelled:
            return
          default:
            onImageLoadFailure?(url)
          }
        }
        .resizable()
    case .image(let image):
      image.resizable()
    case .data(let data):
      if let image = UIImage(data: data) {
        Image(uiImage: image).resizable()
      } else {
        Color.neutral150
      }
    }
  }

  private func stateContent(icon: SDG.Image, color: Color) -> some View {
    square {
      Color.neutral0
        .overlay {
          Image(sdg: icon)
            .templateIcon(size: Constants.indicatorSize, color: color)
        }
    }
  }

  private var playIndicator: some View {
    Circle()
      .fill(Color.sdgBlack_40)
      .frame(width: Constants.indicatorSize, height: Constants.indicatorSize)
      .overlay {
        Image(sdg: .icCommonTriangleup)
          .templateIcon(size: Constants.iconSize, color: model.playIcColor)
          .rotationEffect(.degrees(90))
      }
  }

  private func leftIcon(_ leftIc: LeftIc) -> some View {
    Circle()
      .fill(leftIc.backgroundColor)
      .frame(width: Constants.leftBackgroundSize, height: Constants.leftBackgroundSize)
      .overlay {
        Image(sdg: leftIc.icon)
          .templateIcon(size: Constants.iconSize, color: leftIc.iconColor)
      }
  }

  private func iconButton<Label: View>(
    _ action: (() -> Void)?,
    @ViewBuilder label: () -> Label
  ) -> some View {
    actionContent(action) {
      label()
        .frame(width: Constants.touchSize, height: Constants.touchSize)
        .contentShape(Rectangle())
    }
  }

  @ViewBuilder
  private func actionContent<Label: View>(
    _ action: (() -> Void)?,
    @ViewBuilder label: () -> Label
  ) -> some View {
    if let action {
      Button(action: action, label: label)
        .buttonStyle(.plain)
    } else {
      label()
    }
  }
}

#Preview {
  HStack(spacing: .spacing8) {
    SDGThumbnail(
      model: .init(
        state: .default(.image(Image(sdg: .avatarEmptyDot))),
        showClearIc: true,
        showLeftIc: false,
        showPlayIc: false
      )
    )
    .frame(width: 86)

    SDGThumbnail(
      model: .init(
        state: .default(.image(Image(sdg: .avatarEmptyDot))),
        showClearIc: true,
        showLeftIc: true,
        showPlayIc: true,
        leftIc: .init(icon: .icCommonMore, iconColor: .neutral0, backgroundColor: .neutral700)
      )
    )

    SDGThumbnail(
      model: .init(state: .retry, showClearIc: false, showLeftIc: false, showPlayIc: false)
    )

    SDGThumbnail(
      model: .init(state: .empty, showClearIc: false, showLeftIc: false, showPlayIc: false)
    )
  }
  .frame(width: 320)
  .padding(.spacing16)
}
