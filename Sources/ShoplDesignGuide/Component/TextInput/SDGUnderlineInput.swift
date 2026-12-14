//
//  SDGUnderlineInput.swift
//  ShoplDesignGuide
//
//  Created by Jerry on 5/30/25.
//

import SwiftUI

/// 한 줄의 텍스트 또는 비밀번호를 입력하는 밑줄형 인풋입니다.
/// 실제 편집 포커스와 호출 화면의 검증 상태를 독립적으로 표시합니다.
public struct SDGUnderlineInput: View {
  /// 컴포넌트 디자인 가이드 버전입니다.
  public static let version = "2.3.36"

  /// Figma의 State입니다. error는 편집 중에도 호출 화면이 해제할 때까지 유지됩니다.
  public enum State: CaseIterable {
    case `default`, focused, completed, disabled, error
  }

  private enum Metrics {
    static let fieldHeight: CGFloat = 43
    static let underlineThickness: CGFloat = 1
    static let clearIconSize: CGFloat = 18
    static let rightIconSize: CGFloat = 20
  }

  /// Underline Input 인스턴스의 상태, 안내 문구와 오른쪽 아이콘 설정입니다.
  public struct Model {
    /// Figma의 State입니다. focused는 편집을 요청하고 disabled는 모든 터치를 차단합니다.
    public var state: State
    /// Figma의 Placeholder로, 값이 비었을 때 표시합니다.
    public var placeholder: String
    /// Figma의 Show Right ic입니다. 아이콘을 숨겨도 Text Masking 설정은 유지됩니다.
    public var showRightIc: Bool
    /// Figma의 Right ic로, Default에서 표시할 아이콘입니다.
    public var rightIc: SDG.Image

    /// - Parameters:
    ///   - state: 호출 화면이 지정하는 상태. 오류 해제만으로는 편집을 종료하지 않습니다.
    ///   - placeholder: 값이 비었을 때 표시할 안내 문구.
    ///   - showRightIc: 마스킹을 전환할 오른쪽 버튼의 표시 여부.
    ///   - rightIc: Default 상태의 오른쪽 아이콘. 생략하면 가이드의 ic_view를 사용합니다.
    public init(
      state: State,
      placeholder: String,
      showRightIc: Bool,
      rightIc: SDG.Image = .icView
    ) {
      self.state = state
      self.placeholder = placeholder
      self.showRightIc = showRightIc
      self.rightIc = rightIc
    }
  }

  private let model: Model
  @Binding private var text: String
  private let externalMasking: Binding<Bool>?
  @SwiftUI.State private var legacyMasking = false
  private let legacyOption: Binding<UnderlineInputOption>?
  private let onFocusChange: ((Bool) -> Void)?
  @SwiftUI.State private var wantsFocus = false
  @SwiftUI.State private var isEditing = false

  private var isMasked: Bool { externalMasking?.wrappedValue ?? legacyMasking }
  private var hasError: Bool {
    model.state == .error || legacyOption?.wrappedValue.isError == true
  }
  private var isDisabled: Bool { model.state == .disabled }
  private var isCompleted: Bool { !isEditing && !text.isEmpty && !hasError && !isDisabled }
  private var rightIcon: SDG.Image {
    if externalMasking != nil, !isEditing, text.isEmpty, model.state == .default {
      return model.rightIc
    }
    return isMasked ? .icHide : .icView
  }

  /// - Parameters:
  ///   - model: Figma의 State, Placeholder, Show Right ic, Right ic 설정.
  ///   - text: Figma의 Text에 대응하는 실제 입력값. 마스킹을 켜도 원문을 보존합니다.
  ///   - textMasking: Figma의 Text Masking. 오른쪽 버튼으로 변경한 값도 이 바인딩에 반영합니다.
  ///   - onFocusChange: 실제 편집을 시작하면 true, 종료하면 false를 전달합니다.
  ///     생략하면 알리지 않습니다.
  public init(
    model: Model,
    text: Binding<String>,
    textMasking: Binding<Bool>,
    onFocusChange: ((Bool) -> Void)? = nil
  ) {
    self.model = model
    _text = text
    externalMasking = textMasking
    legacyOption = nil
    self.onFocusChange = onFocusChange
  }

  /// 검증 메시지와 기존 포커스 바인딩을 사용하는 호출 화면을 위한 초기화 함수입니다.
  /// 새 API로 전환할 때는 마스킹 상태를 `textMasking` 바인딩으로 전달하고
  /// 포커스 변경을 `onFocusChange`에서 받습니다.
  /// 기존 `option`을 사용했다면 호출 화면에서 안내·검증 메시지를 표시하고
  /// 글자 수 제한을 적용합니다.
  /// - Parameters:
  ///   - placeHolder: 빈 값의 안내 문구.
  ///   - text: 입력값. 삭제와 편집 결과를 반영합니다.
  ///   - option: 안내·검증 메시지와 평문 편집의 글자 수 제한. 생략하면 메시지와 제한이 없습니다.
  ///   - isFocused: 실제 편집 시작·종료를 전달받는 바인딩.
  ///   - isSecureTextEntry: true이면 마스킹으로 시작하며 오른쪽 버튼으로 표시를 전환합니다.
  ///   - isDisabled: true이면 필드와 아이콘의 터치를 차단합니다.
  @available(*, deprecated, message: "init(model:text:textMasking:onFocusChange:)를 사용하세요.")
  public init(
    placeHolder: String,
    text: Binding<String>,
    option: Binding<UnderlineInputOption>? = nil,
    isFocused: Binding<Bool>,
    isSecureTextEntry: Bool,
    isDisabled: Bool = false
  ) {
    model = Model(
      state: isDisabled ? .disabled : .default,
      placeholder: placeHolder,
      showRightIc: isSecureTextEntry
    )
    _text = text
    externalMasking = nil
    _legacyMasking = .init(initialValue: isSecureTextEntry)
    legacyOption = option
    onFocusChange = { isFocused.wrappedValue = $0 }
  }

  public var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      VStack(spacing: SDGSpacing.spacing4.rawValue) {
        HStack(spacing: SDGSpacing.spacing10.rawValue) {
          editingArea
          if isEditing && !text.isEmpty && !isDisabled {
            iconButton(.icInputDelete, size: Metrics.clearIconSize) { text = "" }
          }
          if model.showRightIc {
            iconButton(rightIcon, size: Metrics.rightIconSize) {
              if let externalMasking {
                externalMasking.wrappedValue.toggle()
              } else {
                legacyMasking.toggle()
              }
            }
          }
        }
        .frame(height: SDG.Typography.title2_R.lineHeight)
        Rectangle()
          .fill(hasError ? SDG.Color.red300.color : SDG.Color.neutral200.color)
          .frame(height: Metrics.underlineThickness)
          .allowsHitTesting(false)
      }
      .padding(.vertical, SDGSpacing.spacing8.rawValue)
      .frame(height: Metrics.fieldHeight)
      .background {
        Color.clear.contentShape(Rectangle()).onTapGesture { wantsFocus = true }
      }
      .disabled(isDisabled)

      if let option = legacyOption?.wrappedValue,
        !option.validateMessages.isEmpty || !option.messages.isEmpty {
        messages(option)
      }
    }
    .onAppear {
      if model.state == .focused { wantsFocus = true }
    }
    .onChange(of: model.state) { [previous = model.state] state in
      switch state {
      case .focused: wantsFocus = true
      case .disabled: wantsFocus = false
      case .default, .completed:
        // 호출 화면이 오류만 해제할 때는 편집 중인 커서와 키보드를 유지합니다.
        if previous != .error { wantsFocus = false }
      case .error: break
      }
    }
    .onChange(of: text) { value in
      if !isMasked, let limit = legacyOption?.wrappedValue.characterLimit, value.count > limit {
        text = String(value.prefix(limit))
      }
    }
  }

  private var editingArea: some View {
    ZStack(alignment: .leading) {
      UnderlineInputEditor(
        text: $text,
        placeholder: model.placeholder,
        masked: isMasked,
        disabled: isDisabled,
        wantsFocus: wantsFocus,
        moveToEnd: isCompleted,
        onFocusChange: { focused in
          isEditing = focused
          wantsFocus = focused
          onFocusChange?(focused)
        }
      )
      .opacity(isEditing ? 1 : 0)
      if !isEditing {
        let displayText = isMasked ? String(repeating: "●", count: text.count) : text
        Text(verbatim: text.isEmpty ? model.placeholder : displayText)
          .typo(.title2_R, isDisabled ? .neutral300 : (text.isEmpty ? .neutral350 : .neutral700))
          .lineLimit(1)
          .truncationMode(.tail)
          .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
          .contentShape(Rectangle())
          .onTapGesture { wantsFocus = true }
      }
    }
    .frame(maxWidth: .infinity)
  }

  private func iconButton(
    _ image: SDG.Image,
    size: CGFloat,
    action: @escaping () -> Void
  ) -> some View {
    Button(
      action: action,
      label: {
        Image(sdg: image)
          .resizable()
          .foregroundStyle(SDG.Color.neutral400.color)
          .frame(width: size, height: size)
          .frame(height: SDG.Typography.title2_R.lineHeight)
          .contentShape(Rectangle())
      }
    )
    .buttonStyle(.plain)
  }

  private func messages(_ option: UnderlineInputOption) -> some View {
    VStack(alignment: .leading, spacing: SDGSpacing.spacing2.rawValue) {
      ForEach(option.validateMessages.indices, id: \.self) { index in
        let message = option.validateMessages[index]
        let solved = message.status == .solved
        HStack(spacing: SDGSpacing.spacing4.rawValue) {
          Image(sdg: solved ? .icCommonCheckS : .icCommonX)
            .resizable()
            .frame(width: 14, height: 14)
            .foregroundColor(solved ? .primary300 : .red300)
          Text(message.message).typo(.body3_R, solved ? .primary300 : .red300)
        }
      }
      ForEach(option.messages.indices, id: \.self) { index in
        Text(option.messages[index]).typo(.body3_R, .neutral400)
      }
    }
    .padding(.top, SDGSpacing.spacing2.rawValue)
  }
}

extension SDGUnderlineInput {
  /// 기존 호출 화면이 전달하는 안내·검증 결과와 평문 글자 수 제한입니다.
  public struct UnderlineInputOption: Equatable {
    /// 호출 화면이 검증한 조건 하나의 해결 여부와 표시 문구입니다.
    public struct ValidateMessage: Equatable {
      public enum Status: Equatable {
        case solved, notSolved
      }

      public let status: Status
      public let message: String

      /// - Parameters:
      ///   - status: notSolved인 조건이 하나라도 있으면 오류 밑줄을 표시합니다.
      ///   - message: 해당 조건에 표시할 문구.
      public init(status: Status, message: String) {
        self.status = status
        self.message = message
      }
    }

    var isError: Bool { validateMessages.contains { $0.status == .notSolved } }
    var messages: [String]
    var validateMessages: [ValidateMessage]
    let characterLimit: Int?

    /// - Parameters:
    ///   - messages: 검증 결과 아래에 순서대로 표시할 안내 문구.
    ///   - validateMessages: 각 조건의 검증 결과. 빈 배열이면 검증 오류가 없습니다.
    ///   - characterLimit: 평문으로 값을 변경할 때 적용하는 최대 문자 수. nil이면 제한이 없습니다.
    public init(
      messages: [String],
      validateMessages: [ValidateMessage],
      characterLimit: Int? = nil
    ) {
      self.messages = messages
      self.validateMessages = validateMessages
      self.characterLimit = characterLimit
    }
  }
}

#Preview {
  SDGUnderlineInput(
    model: .init(state: .error, placeholder: "비밀번호", showRightIc: true),
    text: .constant("password"),
    textMasking: .constant(true)
  )
  .padding()
}
