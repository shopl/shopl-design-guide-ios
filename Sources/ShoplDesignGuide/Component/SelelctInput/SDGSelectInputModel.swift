//
//  SDGSelectInputModel.swift
//  ShoplDesignGuide
//
//  Created by kai on 10/14/26.
//

import SwiftUI

extension SDGSelectInput {
  /// Select Input의 선택값, 배경, 상태와 표시 옵션을 묶습니다. 값의 변경은 호출 화면이 담당합니다.
  public struct SelectInputModel {
    /// Figma Selected Element의 Type입니다. 2 Image는 텍스트, 이미지 규격, 단일·다중 선택 여부를 행별로 지정합니다.
    public enum Selection {
      /// 한 줄의 선택 문구입니다.
      case text(String)
      /// Small(30pt) 아바타와 선택 문구입니다. URL이 없으면 아바타의 기본 이미지를 표시합니다.
      case avatar(text: String, userId: String, imageURL: URL?)
      /// 이미지와 텍스트 한 행을 40pt 필드에 표시합니다.
      case singleImage(ImageRow)
      /// 이미지와 텍스트 두 행을 전달한 순서대로 80pt 필드에 표시합니다.
      case twoImages(ImageRow, ImageRow)
    }

    /// 1 Image와 2 Image에서 공통으로 사용하는 한 행의 텍스트와 이미지입니다.
    public struct ImageRow {
      public let text: String
      public let image: Image
      public let imageType: SelectedElementImage.ImageType
      /// 이 행의 단일·다중 선택 여부입니다. nil이면 필드의 설정을 따릅니다.
      public let isMultipleSelection: Bool?

      /// 필드의 단일·다중 선택 설정을 따르는 이미지 행을 만듭니다.
      /// - Parameters:
      ///   - text: 이 행의 선택 문구입니다. 다중 선택의 +N 표기는 호출부에서 구성합니다.
      ///   - image: 지정한 규격에 맞춰 비율을 유지하며 표시할 이미지입니다.
      ///   - imageType: 이 행에 적용할 With circular, Square 또는 Rectangle 규격입니다.
      public init(text: String, image: Image, imageType: SelectedElementImage.ImageType) {
        self.init(text: text, image: image, imageType: imageType, isMultipleSelection: nil)
      }

      /// - Parameters:
      ///   - text: 이 행의 선택 문구입니다. 다중 선택의 +N 표기는 호출부에서 구성합니다.
      ///   - image: 지정한 규격에 맞춰 비율을 유지하며 표시할 이미지입니다.
      ///   - imageType: 이 행에 적용할 With circular, Square 또는 Rectangle 규격입니다.
      ///   - isMultipleSelection: true이면 중간 말줄임, false이면 끝 말줄임을 적용합니다.
      ///     nil이면 필드의 설정을 따릅니다.
      public init(
        text: String,
        image: Image,
        imageType: SelectedElementImage.ImageType,
        isMultipleSelection: Bool?
      ) {
        self.text = text
        self.image = image
        self.imageType = imageType
        self.isMultipleSelection = isMultipleSelection
      }
    }

    private enum Source {
      case selection(Selection?)
      case legacy([SelectedElement])
    }

    private let source: Source

    /// 새 초기화 함수로 전달한 선택값입니다. 배열 기반 초기화 함수로 생성한 모델은 기존 selectedElements로 읽습니다.
    public var selection: Selection? {
      guard case let .selection(value) = source else { return nil }
      return value
    }

    /// 표시할 행을 기존 배열 형식으로 제공합니다.
    @available(*, deprecated, message: "새 모델은 selection으로 선택값을 읽으세요.")
    public var selectedElements: [SelectedElement] { elements }

    var elements: [SelectedElement] {
      switch source {
      case let .legacy(elements): return elements
      case .selection(nil): return []
      case let .selection(.text(text)): return [SelectedElement(text: text, visual: nil)]
      case let .selection(.avatar(text, userId, imageURL)):
        return [SelectedElement(text: text, visual: .avatar(userId: userId, imageURL: imageURL))]
      case let .selection(.singleImage(row)): return [SelectedElement(row)]
      case let .selection(.twoImages(first, second)): return [SelectedElement(first), SelectedElement(second)]
      }
    }

    public let placeholder: String
    public let inputField: InputField
    public let state: State
    /// Figma의 Show Clear ic입니다. 화살표는 Disabled에서 항상 숨기며 나머지 상태에서 표시합니다.
    public let showClearIcon: Bool
    /// 선택 문구의 기본 말줄임 설정입니다. 이미지 행에서 단일·다중 선택 여부를 지정하면 그 값을 우선합니다.
    public let isMultipleSelection: Bool

    /// - Parameters:
    ///   - selection: 필드 전체의 선택값입니다. nil이거나 상태가 Default이면 placeholder를 표시합니다.
    ///   - placeholder: 선택값 대신 표시할 안내 문구입니다.
    ///   - inputField: 기본 배경입니다. Error 상태에서는 오류 배경이 우선합니다.
    ///   - state: 필드의 표시 및 터치 상태입니다. Disabled에서는 모든 터치를 차단합니다.
    ///   - showClearIcon: Clear 아이콘을 표시합니다. 기본값은 false이며 화살표와 독립적입니다.
    ///   - isMultipleSelection: true이면 선택 문구의 중간을, 기본값 false이면 끝을 말줄임합니다.
    ///     이미지 행에 별도 설정이 있으면 그 행의 값을 따릅니다.
    public init(
      selection: Selection?,
      placeholder: String,
      inputField: InputField,
      state: State,
      showClearIcon: Bool = false,
      isMultipleSelection: Bool = false
    ) {
      self.source = .selection(selection)
      self.placeholder = placeholder
      self.inputField = inputField
      self.state = state
      self.showClearIcon = showClearIcon
      self.isMultipleSelection = isMultipleSelection
    }

    /// 최대 두 행의 기존 배열과 초기화 함수 참조를 지원합니다.
    @available(*, deprecated, message: "selection:에 .text, .avatar, .singleImage 또는 .twoImages를 전달하세요.")
    public init(
      selectedElements: [SelectedElement] = [],
      placeholder: String,
      inputField: InputField,
      state: State
    ) {
      self.init(
        selectedElements: selectedElements,
        placeholder: placeholder,
        inputField: inputField,
        state: state,
        showClearIcon: false,
        isMultipleSelection: nil
      )
    }

    /// 기존 배열의 행 순서와 커스텀 콘텐츠를 보존합니다.
    /// isMultipleSelection을 생략하면 두 행일 때 중간 말줄임을 사용합니다.
    @available(*, deprecated, message: "selection:과 isMultipleSelection:으로 선택 유형과 말줄임을 지정하세요.")
    public init(
      selectedElements: [SelectedElement] = [],
      placeholder: String,
      inputField: InputField,
      state: State,
      showClearIcon: Bool = false,
      isMultipleSelection: Bool? = nil
    ) {
      assert(selectedElements.count <= 2, "SDGSelectInput supports up to two selected elements.")
      self.source = .legacy(Array(selectedElements.prefix(2)))
      self.placeholder = placeholder
      self.inputField = inputField
      self.state = state
      self.showClearIcon = showClearIcon
      self.isMultipleSelection = isMultipleSelection ?? (selectedElements.count > 1)
    }

    public enum InputField {
      case gray
      case white

      var color: SDG.Color {
        switch self {
        case .gray:
          .neutral50
        case .white:
          .neutral0
        }
      }
    }

    public enum State {
      case `default`
      case selected
      case disabled
      case error
    }

    /// 배열 기반 호출에서 사용하던 한 행입니다. 새 호출에서는 필드 단위 Selection을 사용합니다.
    public struct SelectedElement {
      enum Visual {
        case avatar(userId: String, imageURL: URL?)
        case image(Image, SelectedElementImage.ImageType)
        case custom(AnyView)
      }

      public let text: String
      let visual: Visual?
      let isMultipleSelection: Bool?

      fileprivate init(text: String, visual: Visual?, isMultipleSelection: Bool? = nil) {
        self.text = text
        self.visual = visual
        self.isMultipleSelection = isMultipleSelection
      }

      fileprivate init(_ row: ImageRow) {
        self.init(text: row.text, visual: .image(row.image, row.imageType), isMultipleSelection: row.isMultipleSelection)
      }

      @available(*, deprecated, message: "Selection.text(_:)를 사용하세요.")
      public init(text: String) {
        self.init(text: text, visual: nil)
      }

      @available(*, deprecated, message: "ImageRow를 .singleImage 또는 .twoImages에 전달하세요.")
      public init(
        text: String,
        image: Image,
        imageType: SelectedElementImage.ImageType
      ) {
        self.init(text: text, visual: .image(image, imageType))
      }

      /// 호출부가 구성한 기존 View를 그대로 표시합니다.
      @available(*, deprecated, message: "콘텐츠에 해당하는 Selection의 타입을 사용하세요.")
      public init<Content: View>(
        text: String,
        @ViewBuilder content: () -> Content
      ) {
        self.init(text: text, visual: .custom(AnyView(content())))
      }
    }
  }
}
