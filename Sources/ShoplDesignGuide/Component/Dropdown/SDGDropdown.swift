//
//  SDGDropdown.swift
//  shopl-design-guide-ios
//
//  Created by Jerry on 5/28/25.
//

import SwiftUI

/// 선택한 값이나 안내 문구를 표시하고, 필드 전체를 탭하면 옵션 목록을 요청하는 드롭다운입니다.
public struct SDGDropdown: View {
  /// 드롭다운 컴포넌트의 디자인 가이드 버전입니다.
  public static let version = "2.3.40"

  /// Figma의 `State`로, 표시할 문구와 색상, 탭 가능 여부를 결정합니다.
  public enum State: Equatable {
    case `default`
    case selected
    case disabled
    case error
  }

  /// Figma의 `Input Field`에 대응하는 기본 배경입니다. Error 상태에서는 오류 배경을 사용합니다.
  public enum InputField: Equatable {
    case lightGray
    case white

    fileprivate var color: Color {
      switch self {
      case .lightGray: return .neutral50
      case .white: return .neutral0
      }
    }
  }

  /// 기존 호출에서 사용하던 드롭다운 상태입니다.
  @available(*, deprecated, renamed: "State")
  public typealias Status = State

  /// 기존 배경색 선택지입니다. Neutral/50은 LightGray, Neutral/0은 White에 대응합니다.
  @available(*, deprecated, message: "InputField의 .lightGray 또는 .white를 사용하세요.")
  public enum BackgroundColor: Equatable {
    case neutral50
    case neutral0
  }

  /// 드롭다운 인스턴스의 문구와 디자인 설정입니다. 선택값과 상태는 호출 화면이 갱신합니다.
  public struct Model: Equatable {
    public let placeholder: String
    public let text: String
    public let state: State
    public let inputField: InputField
    fileprivate let displayText: String

    /// 상태에 따라 Figma 인스턴스에서 노출하는 문구를 표시합니다.
    /// - Parameters:
    ///   - placeholder: Default 상태에서 표시할 `Placeholder`입니다.
    ///   - text: Selected, Disabled, Error 상태에서 표시할 `Text`입니다. 생략하면 빈 문자열을 표시합니다.
    ///   - state: 호출 화면이 지정한 `State`입니다. 문구의 내용으로 상태를 추론하지 않습니다.
    ///   - inputField: `Input Field`의 기본 배경입니다. 생략하면 LightGray를 사용합니다.
    public init(
      placeholder: String,
      text: String = "",
      state: State,
      inputField: InputField = .lightGray
    ) {
      self.placeholder = placeholder
      self.text = text
      self.state = state
      self.inputField = inputField
      self.displayText = state == .default ? placeholder : text
    }

    @available(*, deprecated, renamed: "placeholder")
    public var placeHolder: String { placeholder }

    @available(*, deprecated, renamed: "state")
    public var status: Status { state }

    @available(*, deprecated, message: "inputField를 사용하세요.")
    public var backgroundColor: BackgroundColor { inputField == .lightGray ? .neutral50 : .neutral0 }

    /// 기존 호출의 문구 표시 규칙을 유지합니다.
    /// - Parameters:
    ///   - placeHolder: `text`가 비어 있거나 공백으로만 이루어졌을 때 표시할 문구입니다.
    ///   - text: 상태에 관계없이 우선 표시할 문구입니다. 기본값은 빈 문자열입니다.
    ///   - status: 필드의 상태입니다. 생략하면 Default입니다.
    ///   - backgroundColor: 기본 배경색입니다. 생략하면 Neutral/50을 사용합니다.
    @available(*, deprecated, message: "init(placeholder:text:state:inputField:)에서 상태별 문구를 지정하세요.")
    public init(
      placeHolder: String,
      text: String = "",
      status: Status = .default,
      backgroundColor: BackgroundColor = .neutral50
    ) {
      self.placeholder = placeHolder
      self.text = text
      self.state = status
      self.inputField = backgroundColor == .neutral50 ? .lightGray : .white
      self.displayText = text.isBlank ? placeHolder : text
    }
  }

  private let model: Model
  private let onTap: () -> Void

  private var textColor: SDG.Color {
    switch model.state {
    case .default: return .neutral350
    case .selected, .disabled, .error: return .neutral700
    }
  }

  private var iconColor: Color {
    isDisabled ? .neutral300 : .neutral700
  }

  private var backgroundColor: Color {
    switch model.state {
    case .error: return .red300_10
    default: return model.inputField.color
    }
  }

  private var isDisabled: Bool {
    model.state == .disabled
  }

  /// 선택 목록을 여는 동작을 호출 화면에 연결합니다.
  /// - Parameters:
  ///   - model: 표시할 문구, 상태, 배경 설정입니다.
  ///   - onTap: 활성 필드를 탭할 때 호출합니다. 호출 화면에서 List Popup을 표시하고 선택 결과를 반영합니다.
  public init(
    model: Model,
    onTap: @escaping () -> Void
  ) {
    self.model = model
    self.onTap = onTap
  }

  public var body: some View {
    Button(action: onTap) {
      HStack(spacing: SDGSpacing.spacing10.rawValue) {
        Text(model.displayText)
          .typo(.body1_R, textColor)
          .opacity(isDisabled ? 0.3 : 1)
          .lineLimit(1)
          .truncationMode(.tail)
          .frame(maxWidth: .infinity, alignment: .leading)

        Image(sdg: .icCommonDropdown)
          .resizable()
          .frame(width: 20, height: 20)
          .foregroundColor(iconColor)
      }
      .padding(.horizontal, .spacing12)
      .padding(.vertical, .spacing10)
      .frame(height: 40)
      .background(backgroundColor, in: RoundedRectangle(cornerRadius: SDGCornerRadius.radius12.rawValue, style: .continuous))
    }
    .buttonStyle(NoTapAnimationButtonStyle())
    .disabled(isDisabled)
  }
}

#Preview {
  VStack {
    SDGDropdown(model: .init(placeholder: "선택하세요", text: "서울", state: .default), onTap: { })
    SDGDropdown(model: .init(placeholder: "선택하세요", text: "서울", state: .selected, inputField: .white), onTap: { })
    SDGDropdown(model: .init(placeholder: "선택하세요", text: "서울", state: .disabled), onTap: { })
    SDGDropdown(model: .init(placeholder: "선택하세요", text: "서울", state: .error), onTap: { })
  }
  .padding()
  .background(Color.neutral150)
}
