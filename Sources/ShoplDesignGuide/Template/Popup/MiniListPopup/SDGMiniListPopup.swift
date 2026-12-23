//
//  SDGMiniListPopup.swift
//  ShoplDesignGuide
//
//  Created by dino on 9/30/26.
//

import SwiftUI
import UIKit

/// SDG - Popup - Mini List Popup
///
/// 특정 요소(더보기 버튼 등) 가까이에 노출하여, 간단한 동작 중 하나를 선택하는 작은 리스트 형태의 팝업 템플릿이다.
/// 메뉴 콘텐츠를 렌더링하며, 버튼 기준 팝업 표시에는 `miniListPopup`을 사용한다.
///
/// - Body는 가이드상 최대 5개(Figma `Show Body 1~5`)까지 노출하는 것을 권장한다. 개수를 강제하지는 않는다.
/// - 각 Body의 Label 상태는 Figma `Mini List Popup Label`의 `State`에 대응하는 ``Item/State``로 지정한다.
/// - [Figma](https://www.figma.com/design/qWVshatQ9eqoIn4fdEZqWy/SDG?node-id=31843-1808&m=dev)
public struct SDGMiniListPopup: View {
  /// 컴포넌트 디자인 가이드 버전.
  public static let version = "2.5.70"

  /// Mini List Popup의 Body 항목.
  public struct Item: Identifiable {
    /// Figma `Mini List Popup Label`의 `State`(Default / Selected / Delete)에 대응하는 Label 상태.
    public enum State: Equatable {
      /// 기본 상태. Label `neutral700`.
      case `default`
      /// 현재 선택된 항목을 표시하는 상태. Label `primary300`, 접근성에서 선택된 항목으로 안내한다.
      case selected
      /// 삭제처럼 주의가 필요한 동작을 표시하는 상태. Label `red300`.
      case delete

      var color: SDG.Color {
        switch self {
        case .default: return .neutral700
        case .selected: return .primary300
        case .delete: return .red300
        }
      }
    }

    public let id: String
    public let title: String
    public let color: SDG.Color
    public let isEnabled: Bool
    /// ``init(id:title:state:isEnabled:)``로 만든 항목의 Label 상태. 컬러를 직접 지정한 항목은 `nil`이다.
    public let state: State?

    /// 가이드의 Label 상태로 항목을 만든다.
    /// - Parameters:
    ///   - id: 선택 시 `onSelect`로 전달되는 식별자.
    ///   - title: Label 문구. 최대 2줄 표시 후 말줄임 처리한다.
    ///   - state: Label 상태. 상태에 따라 Label 컬러가 정해진다.
    ///   - isEnabled: `false`이면 선택할 수 없다.
    public init(
      id: String,
      title: String,
      state: State,
      isEnabled: Bool = true
    ) {
      self.id = id
      self.title = title
      self.color = state.color
      self.isEnabled = isEnabled
      self.state = state
    }

    /// Label 컬러를 직접 지정해 항목을 만든다. 기존 호출부 호환을 위해 유지한다.
    /// 가이드의 Default / Selected / Delete에 해당하면 ``init(id:title:state:isEnabled:)``를 사용한다.
    /// - Parameters:
    ///   - id: 선택 시 `onSelect`로 전달되는 식별자.
    ///   - title: Label 문구. 최대 2줄 표시 후 말줄임 처리한다.
    ///   - color: Label 컬러. 생략하면 `neutral700`(Default와 같은 컬러)이다.
    ///   - isEnabled: `false`이면 선택할 수 없다.
    public init(
      id: String,
      title: String,
      color: SDG.Color = .neutral700,
      isEnabled: Bool = true
    ) {
      self.id = id
      self.title = title
      self.color = color
      self.isEnabled = isEnabled
      self.state = nil
    }
  }

  public struct PresentationOptions: Equatable {
    /// 호출 버튼과 메뉴 사이의 간격(pt).
    public var sourceSpacing: CGFloat
    /// 소유 화면의 Safe Area 안쪽에 추가할 메뉴 경계 여백.
    public var screenInsets: UIEdgeInsets

    public init(
      sourceSpacing: CGFloat,
      screenInsets: UIEdgeInsets
    ) {
      self.sourceSpacing = sourceSpacing
      self.screenInsets = screenInsets
    }
  }

  private let items: [Item]
  private let onSelect: (String) -> Void

  public init(
    items: [Item],
    onSelect: @escaping (String) -> Void
  ) {
    self.items = items
    self.onSelect = onSelect
  }

  public var body: some View {
    GeometryReader { geometry in
      ScrollView(showsIndicators: false) {
        VStack(spacing: 0) {
          ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
            row(item)
            if index < items.count - 1 {
              SDG.Color.neutral200.color
                .frame(height: SDGMiniListPopupStyle.dividerHeight)
            }
          }
        }
      }
      .scrollDisabled(
        geometry.size.height >= SDGMiniListPopupStyle.height(itemCount: items.count)
      )
    }
    .frame(width: SDGMiniListPopupStyle.width)
    .background(SDG.Color.neutral0.color)
    .clipShape(RoundedRectangle(cornerRadius: SDGMiniListPopupStyle.cornerRadius))
    .ignoresSafeArea()
  }
}

extension SDGMiniListPopup {
  private func row(_ item: Item) -> some View {
    Button {
      onSelect(item.id)
    } label: {
      Text(item.title)
        .typo(.body1_R, item.color)
        .lineLimit(2)
        .truncationMode(.tail)
        .multilineTextAlignment(.leading)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 12)
        .frame(height: SDGMiniListPopupStyle.rowHeight)
        .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .disabled(!item.isEnabled)
    // 선택 상태는 컬러만으로 구분되므로 VoiceOver에도 전달한다.
    .accessibilityAddTraits(item.state == .selected ? .isSelected : [])
  }
}

extension View {
  /// 호출 버튼에 적용하며 표시 상태는 호출부에서 관리한다.
  /// 선택 시 닫힘 완료 후 `onDismiss`, `onSelect` 순서로 통지한다.
  public func miniListPopup(
    isPresented: Bool,
    items: [SDGMiniListPopup.Item],
    options: SDGMiniListPopup.PresentationOptions,
    onSelect: @escaping (String) -> Void,
    onDismiss: @escaping () -> Void
  ) -> some View {
    background {
      SDGMiniListPopupPresenter(
        isPresented: isPresented,
        items: items,
        options: options,
        onSelect: onSelect,
        onDismiss: onDismiss
      )
    }
  }
}

enum SDGMiniListPopupStyle {
  static let width: CGFloat = 200
  static let rowHeight: CGFloat = 48
  static let dividerHeight: CGFloat = 1
  static let cornerRadius: CGFloat = 12
  static let shadowRadius: CGFloat = 8

  static func height(itemCount: Int) -> CGFloat {
    CGFloat(itemCount) * rowHeight + CGFloat(max(0, itemCount - 1)) * dividerHeight
  }
}
