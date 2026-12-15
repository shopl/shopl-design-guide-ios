//
//  File.swift
//  ShoplDesignGuide
//
//  Created by Jerry on 8/21/25.
//

import SwiftUI

/// 라벨과 드롭다운으로 하나의 항목을 선택하고, 선택 사항이면 값을 초기화할 수 있는 폼입니다.
public struct SDGDropdownForm: View {
  /// 드롭다운 폼의 디자인 가이드 버전입니다.
  public static let version = "2.0.0"

  /// Figma의 `Label Font Weight`입니다. Bold는 Empha, Normal은 Normal에 대응합니다.
  public enum LabelFontWeight: Equatable {
    case bold
    case normal

    fileprivate var formType: FormType {
      self == .bold ? .empha : .normal
    }
  }

  /// 드롭다운 폼 가이드의 상태입니다. 호출 화면이 선택 결과에 따라 상태를 갱신합니다.
  public enum State: Equatable {
    case `default`
    case completed
    case disabled

    fileprivate var formStatus: SDGCustomForm<SDGDropdown>.Status {
      switch self {
      case .default: return .default
      case .completed: return .completed
      case .disabled: return .disabled
      }
    }

    fileprivate var dropdownState: SDGDropdown.State {
      switch self {
      case .default: return .default
      case .completed: return .selected
      case .disabled: return .disabled
      }
    }
  }

  /// 라벨, 표시 문구, 상태와 디자인 설정을 전달합니다.
  public struct Model {
    public let label: String
    public let labelFontWeight: LabelFontWeight
    public let showLabelIc: Bool
    public let labelIcon: FormIconModel?
    public let showRefreshButton: Bool
    public let isRequired: Bool
    public let state: State
    public let placeholder: String
    public let text: String

    /// 폼에 표시할 문구와 디자인 설정을 지정합니다.
    /// - Parameters:
    ///   - label: Figma의 `Label`입니다.
    ///   - labelFontWeight: Figma의 `Label Font Weight`입니다.
    ///   - showLabelIc: Figma의 `Show Label Ic`입니다. 기본값은 숨김이며, 켜면 전달한 아이콘을 표시합니다.
    ///   - labelIcon: 라벨 아이콘과 탭 동작입니다. 생략하면 아이콘을 표시하지 않습니다.
    ///   - showRefreshButton: Figma의 `Show Refresh Button`입니다. 기본값은 숨김이며, Completed 상태의 선택 사항에 적용합니다.
    ///   - isRequired: 필수 항목이면 라벨 끝에 별표를 표시합니다. 기본값은 선택 사항입니다.
    ///   - state: 호출 화면이 지정한 폼 상태입니다.
    ///   - placeholder: Default 상태에 표시할 안내 문구입니다.
    ///   - text: Completed와 Disabled 상태에 표시할 문구입니다. 생략하면 빈 문자열을 표시합니다.
    public init(
      label: String,
      labelFontWeight: LabelFontWeight,
      showLabelIc: Bool = false,
      labelIcon: FormIconModel? = nil,
      showRefreshButton: Bool = false,
      isRequired: Bool = false,
      state: State,
      placeholder: String,
      text: String = ""
    ) {
      self.label = label
      self.labelFontWeight = labelFontWeight
      self.showLabelIc = showLabelIc
      self.labelIcon = labelIcon
      self.showRefreshButton = showRefreshButton
      self.isRequired = isRequired
      self.state = state
      self.placeholder = placeholder
      self.text = text
    }
  }

  private let model: Model
  @Binding private var disabled: Bool
  private let onRefresh: () -> Void
  private let onSelect: () -> Void

  private var state: State {
    disabled ? .disabled : model.state
  }

  /// 선택 목록과 초기화 동작을 호출 화면에 연결합니다.
  /// - Parameters:
  ///   - model: 폼에 표시할 문구, 상태와 디자인 설정입니다.
  ///   - onRefresh: 표시된 초기화 버튼을 탭할 때 호출합니다. 선택값과 상태는 호출 화면이 갱신합니다.
  ///   - onSelect: 활성 필드를 탭할 때 호출합니다. 호출 화면에서 선택 목록을 표시하고 결과를 반영합니다.
  public init(
    model: Model,
    onRefresh: @escaping () -> Void,
    onSelect: @escaping () -> Void
  ) {
    self.model = model
    self._disabled = .constant(false)
    self.onRefresh = onRefresh
    self.onSelect = onSelect
  }

  /// 기존의 선택값과 비활성 바인딩을 사용하는 호출을 지원합니다.
  /// - Parameters:
  ///   - title: 폼 라벨입니다.
  ///   - icon: 선택적으로 표시할 라벨 아이콘입니다.
  ///   - type: 라벨의 강조형 또는 일반형입니다.
  ///   - selectedText: 비어 있거나 공백이면 안내 문구를 표시합니다.
  ///   - placeHolder: 선택값이 없을 때 표시할 안내 문구입니다.
  ///   - isRequiered: 필수 항목에 별표를 표시하고 초기화 버튼을 숨깁니다.
  ///   - disabled: 필드를 비활성화하고 초기화 버튼을 숨기는 바인딩입니다.
  ///   - onRefresh: 초기화 버튼을 탭할 때 호출합니다.
  ///   - onSelect: 활성 필드를 탭할 때 호출합니다.
  @available(*, deprecated, message: "init(model:onRefresh:onSelect:)에서 폼 상태와 문구를 지정하세요.")
  public init(
    title: String,
    icon: FormIconModel? = nil,
    type: FormType,
    selectedText: String?,
    placeHolder: String,
    isRequiered: Bool = false,
    disabled: Binding<Bool> = .constant(false),
    onRefresh: @escaping () -> Void,
    onSelect: @escaping () -> Void
  ) {
    let hasSelection = !(selectedText?.isBlank ?? true)
    self.model = Model(
      label: title,
      labelFontWeight: type == .empha ? .bold : .normal,
      showLabelIc: icon != nil,
      labelIcon: icon,
      showRefreshButton: true,
      isRequired: isRequiered,
      state: hasSelection ? .completed : .default,
      placeholder: placeHolder,
      // Disabled 상태에서도 기존에 표시하던 안내 문구를 유지합니다.
      text: hasSelection ? (selectedText ?? placeHolder) : placeHolder
    )
    self._disabled = disabled
    self.onRefresh = onRefresh
    self.onSelect = onSelect
  }

  public var body: some View {
    SDGCustomForm(
      title: model.label,
      type: model.labelFontWeight.formType,
      isRequiered: model.isRequired,
      icon: model.showLabelIc ? model.labelIcon : nil,
      onRefresh: model.showRefreshButton ? onRefresh : nil,
      bodyArea: {
        SDGDropdown(
          model: .init(
            placeholder: model.placeholder,
            text: model.text,
            state: state.dropdownState,
            inputField: .lightGray
          ),
          onTap: onSelect
        )
      },
      status: state.formStatus
    )
  }
}

#Preview {
  VStack(spacing: 24) {
    SDGDropdownForm(
      model: .init(
        label: "선택 항목",
        labelFontWeight: .bold,
        showRefreshButton: true,
        state: .completed,
        placeholder: "선택하세요",
        text: "선택한 항목"
      ),
      onRefresh: { },
      onSelect: { }
    )

    SDGDropdownForm(
      model: .init(
        label: "필수 항목의 라벨이 길어지면 여러 줄로 표시합니다",
        labelFontWeight: .normal,
        isRequired: true,
        state: .default,
        placeholder: "선택하세요"
      ),
      onRefresh: { },
      onSelect: { }
    )
  }
  .padding(20)
}
