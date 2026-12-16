//
//  SDGEmptyIcon.swift
//  ShoplDesignGuide
//
//  Created by Jerry on 5/30/25.
//

import SwiftUI

/// 빈 상태의 아이콘과 안내 문구를 세로로 표시합니다.
/// 가이드의 상단 60pt와 좌우 28pt 여백은 호출 화면에서 적용합니다.
public struct SDGEmptyIcon: View {
  /// Empty Icon 컴포넌트의 디자인 버전입니다.
  public static let version = "2.3.35"

  /// Figma의 `Empty ic`에서 선택하는 `Icon Type`입니다.
  public enum IconType: String, CaseIterable {
    case data = "empty_data"
    case search = "empty_search"
    case comment = "empty_comment"
    case contents = "empty_contents"
    case select = "empty_select"
    case schedule = "empty_schedule"
    case user = "empty_user"
    case chat = "empty_chat"
    case workplace = "empty_workplace"

    fileprivate var image: SDG.Image {
      switch self {
      case .data: return .emptyData
      case .search: return .emptySearch
      case .comment: return .emptyComment
      case .contents: return .emptyContents
      case .select: return .emptySelect
      case .schedule: return .emptySchedule
      case .user: return .emptyUser
      case .chat: return .emptyChat
      case .workplace: return .emptyWorkplace
      }
    }
  }

  /// 빈 상태에 표시할 문구와 아이콘을 묶은 모델입니다.
  public struct Model {
    /// Figma의 `Label`에 대응하는 안내 문구입니다.
    public let label: String
    /// Figma의 `Icon Type`에 대응하는 아이콘 종류입니다.
    public let iconType: IconType

    /// - Parameters:
    ///   - label: 아이콘 아래에 중앙 정렬하며, 주어진 너비에서 줄바꿈해 전부 표시할 문구입니다.
    ///   - iconType: 호출 화면이 빈 상태에 맞게 선택한 아이콘 종류입니다.
    public init(label: String, iconType: IconType) {
      self.label = label
      self.iconType = iconType
    }
  }

  private let model: Model
  private let iconSize: CGFloat = 76

  /// - Parameters:
  ///   - model: 표시할 안내 문구와 아이콘 종류입니다.
  public init(model: Model) {
    self.model = model
  }

  public var body: some View {
    VStack(spacing: .spacing10) {
      Image(sdg: model.iconType.image)
        .resizable()
        .frame(width: iconSize, height: iconSize)
        .foregroundStyle(.neutral300)

      Text(sdg: model.label)
        .typo(.body1_R, .neutral300)
        .multilineTextAlignment(.center)
        .lineLimit(nil)
        // 부모가 제안한 너비에서 줄바꿈하고, 모든 줄을 표시할 높이를 확보합니다.
        .fixedSize(horizontal: false, vertical: true)
    }
  }
}

#Preview {
  SDGEmptyIcon(model: .init(label: "결과가 없습니다.", iconType: .data))
}
