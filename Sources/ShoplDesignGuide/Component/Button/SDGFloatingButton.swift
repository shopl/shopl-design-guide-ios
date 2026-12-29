//
//  File.swift
//  ShoplDesignGuide
//
//  Created by Jerry on 9/1/25.
//

import SwiftUI

/// 화면 위에 고정해 자주 사용하는 작업을 실행하는 원형 버튼입니다.
public struct SDGFloatingButton: View {
  /// Floating Button 디자인 가이드 버전입니다.
  public static let version = "2.5.71"

  /// Default와 Disabled의 배경 및 아이콘 색상 조합입니다.
  public struct Colors {
    /// Default 상태의 배경색입니다.
    public let background: Color
    /// Disabled 상태의 배경색입니다.
    public let disabledBackground: Color
    /// 두 상태에서 공통으로 사용하는 아이콘 색상입니다.
    public let iconTint: Color

    /// 각 상태의 배경과 그 위에서 식별할 수 있는 아이콘 색상을 지정합니다.
    /// - Parameters:
    ///   - background: Default 상태의 배경색.
    ///   - disabledBackground: Disabled 상태의 배경색.
    ///   - iconTint: 두 배경과 대비되는 아이콘 색상.
    public init(background: Color, disabledBackground: Color, iconTint: Color) {
      self.background = background
      self.disabledBackground = disabledBackground
      self.iconTint = iconTint
    }

    /// 가이드 기본값인 Primary/300, Primary/50, Neutral/0 조합입니다.
    public static var standard: Colors {
      Colors(background: .primary300, disabledBackground: .primary50, iconTint: .neutral0)
    }
  }
  
  private let icon: Image
  private let colors: Colors
  private let isDisabled: Bool
  private let action: () -> Void
  
  /// 아이콘, 상태와 색상을 지정해 버튼을 만듭니다.
  /// - Parameters:
  ///   - icon: Figma의 Icon에 대응하는 이미지. 지정된 색상으로 표시합니다.
  ///   - colors: 상태별 배경과 아이콘 색상. 생략하면 가이드 기본값을 사용합니다.
  ///   - isDisabled: Figma State의 Disabled 여부. 배경을 전환하며 탭 가능 여부는 호출부가 제어합니다.
  ///   - action: 버튼을 탭했을 때 실행할 동작.
  public init(
    icon: Image,
    colors: Colors = .standard,
    isDisabled: Bool = false,
    action: @escaping () -> Void
  ) {
    self.icon = icon
    self.colors = colors
    self.isDisabled = isDisabled
    self.action = action
  }

  /// 가이드의 기본 배경색과 지정한 아이콘 색상으로 버튼을 만듭니다.
  /// - Parameters:
  ///   - icon: Figma의 Icon에 대응하는 이미지.
  ///   - iconTintColor: Default와 Disabled에서 공통으로 사용하는 아이콘 색상.
  ///   - isDisabled: Figma State의 Disabled 여부. 배경을 전환하며 탭 가능 여부는 호출부가 제어합니다.
  ///   - action: 버튼을 탭했을 때 실행할 동작.
  public init(
    icon: Image,
    iconTintColor: Color,
    isDisabled: Bool = false,
    action: @escaping () -> Void
  ) {
    let standard = Colors.standard
    self.init(
      icon: icon,
      colors: Colors(
        background: standard.background,
        disabledBackground: standard.disabledBackground,
        iconTint: iconTintColor
      ),
      isDisabled: isDisabled,
      action: action
    )
  }
  
  public var body: some View {
    Button {
      action()
    } label: {
      ZStack {
        icon
          .renderingMode(.template)
          .resizable()
          .foregroundStyle(colors.iconTint)
          .frame(width: 40, height: 40)
          .padding(10)
      }
      .background(isDisabled ? colors.disabledBackground : colors.background)
      .cornerRadius(30)
      .shadow(
        color: .neutral900.opacity(0.1),
        radius: 10,
        x: 3,
        y: 6
      )
    }
    .buttonStyle(NoTapAnimationButtonStyle())
    .hideWhenKeyboardAppear()
  }
}

#Preview {
  VStack {
    SDGFloatingButton(
      icon: Image(sdg: .icCommonCheckS),
      iconTintColor: .neutral0,
      isDisabled: false,
      action: {
        
      }
    )
    
    SDGFloatingButton(
      icon: Image(sdg: .icCommonCheckS),
      iconTintColor: .neutral0,
      isDisabled: true,
      action: {
        
      }
    )
  }
}
