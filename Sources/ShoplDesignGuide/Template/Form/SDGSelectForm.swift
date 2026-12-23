//
//  File.swift
//  ShoplDesignGuide
//
//  Created by Jerry on 8/21/25.
//

import SwiftUI

/// 라벨과 선택 입력을 한 폼으로 구성하며, 선택된 비필수 입력의 헤더 Refresh와 입력 안의 Clear를 각각 제어합니다.
public struct SDGSelectForm: View {
  /// Select Form 디자인 가이드 버전입니다.
  public static let version = "2.3.46"

  private let title: String
  private let iconList: [FormIconModel]?
  private let type: FormType
  private let isRequiered: Bool
  private let showRefreshButton: Bool
  private let inputModel: SDGSelectInput.SelectInputModel

  private let onRefresh: () -> Void
  private let onClearTapped: (() -> Void)?
  private let onSelect: () -> Void

  /// 라벨 아이콘 목록을 표시하며 선택된 선택 입력에서 필수가 아닌 경우에만 헤더 Refresh를 표시합니다.
  /// - Parameters:
  ///   - title: 가이드의 Label 문구입니다.
  ///   - iconList: 라벨 옆에 표시할 아이콘 목록입니다. 생략하거나 비어 있으면 아이콘을 표시하지 않습니다.
  ///   - type: 가이드의 Label Font Weight입니다. `.normal`은 Regular, `.empha`는 Semibold를 적용합니다.
  ///   - isRequiered: 필수 표시 여부입니다. 생략하면 필수 표시를 숨깁니다.
  ///   - inputModel: 값, 상태, Clear 아이콘 표시 등 선택 입력의 모델입니다.
  ///   - onRefresh: 헤더 Refresh 버튼을 눌렀을 때 호출합니다.
  ///   - onSelect: 선택 입력을 눌렀을 때 호출합니다.
  public init(
    title: String,
    iconList: [FormIconModel]? = nil,
    type: FormType,
    isRequiered: Bool = false,
    inputModel: SDGSelectInput.SelectInputModel,
    onRefresh: @escaping () -> Void,
    onSelect: @escaping () -> Void
  ) {
    self.init(
      title: title,
      iconList: iconList,
      type: type,
      isRequiered: isRequiered,
      showLabelIc: true,
      showRefreshButton: true,
      inputModel: inputModel,
      onRefresh: onRefresh,
      onSelect: onSelect
    )
  }

  /// 라벨 아이콘, 헤더 Refresh, 입력 안의 Clear를 가이드 설정에 맞춰 조합합니다.
  /// - Parameters:
  ///   - title: 가이드의 Label 문구입니다.
  ///   - iconList: 라벨 옆에 표시할 아이콘 목록입니다. 생략하거나 비어 있으면 아이콘을 표시하지 않습니다.
  ///   - type: 가이드의 Label Font Weight입니다. `.normal`은 Regular, `.empha`는 Semibold를 적용합니다.
  ///   - isRequiered: 필수 표시 여부입니다. 생략하면 필수 표시를 숨깁니다.
  ///   - showLabelIc: 가이드의 Show Label Ic입니다. `true`일 때 전달한 라벨 아이콘을 표시합니다.
  ///   - showRefreshButton: 가이드의 Show Refresh Button입니다. `true`이고 입력 상태가 `.selected`이며 필수 입력이 아닐 때만 헤더 Refresh를 표시합니다.
  ///   - inputModel: 값과 상태를 포함한 선택 입력의 모델입니다. `showClearIcon`으로 입력 안의 Clear 표시를 제어합니다.
  ///   - onRefresh: 헤더 Refresh 버튼을 눌렀을 때 호출합니다.
  ///   - onClearTapped: `.selected` 상태에서 표시된 Clear 버튼을 눌렀을 때 호출합니다. 선택값과 상태는 호출부에서 갱신합니다. 생략하면 별도 Clear 동작 없이 입력 자체의 탭 동작을 따릅니다.
  ///   - onSelect: 선택 입력을 눌렀을 때 호출합니다.
  public init(
    title: String,
    iconList: [FormIconModel]? = nil,
    type: FormType,
    isRequiered: Bool = false,
    showLabelIc: Bool,
    showRefreshButton: Bool,
    inputModel: SDGSelectInput.SelectInputModel,
    onRefresh: @escaping () -> Void,
    onClearTapped: (() -> Void)? = nil,
    onSelect: @escaping () -> Void
  ) {
    self.title = title
    self.iconList = showLabelIc ? iconList : nil
    self.type = type
    self.isRequiered = isRequiered
    self.showRefreshButton = showRefreshButton
    self.inputModel = inputModel
    self.onRefresh = onRefresh
    self.onClearTapped = onClearTapped
    self.onSelect = onSelect
  }

  public var body: some View {
    VStack(spacing: 8) {
      HStack(spacing: 0) {
        Text("")
          .attributeText(
            fullText: isRequiered ? "\(title)*" : title,
            defaultFont: self.type == .empha ? .system(size: 16, weight: .semibold) : .system(size: 16),
            defaultColor: .neutral700,
            highlights: [
              .init(
                word: "*",
                font: .system(size: 16),
                color: .red300,
                underline: false
              )
            ]
          )
          .typo(self.type == .empha ? .body1_SB : .body1_R, .neutral700)
          .frame(minHeight: 28, alignment: .leading)
          .multilineTextAlignment(.leading)
          .lineLimit(nil)

        if let iconList = iconList,
           !iconList.isEmpty {

          HStack(spacing: 0) {
            ForEach(iconList.indices, id: \.self) { index in
              let icon = iconList[index]

              Button {
                icon.onImageTap?()
              } label: {
                ZStack {
                  icon.image
                    .resizable()
                    .foregroundStyle(icon.tintColor)
                    .frame(width: 14, height: 14)
                    .padding(.vertical, 3)
                    .padding(.horizontal, 4)
                }
              }
              .buttonStyle(NoTapAnimationButtonStyle())
            }
          }
        }

        Spacer(minLength: 8)

        if showRefreshButton && inputModel.state == .selected && !isRequiered {
          Button {
            onRefresh()
          } label: {
            ZStack {
              Image(sdg: .icCommonRefresh)
                .renderingMode(.template)
                .resizable()
                .foregroundStyle(.neutral400)
                .frame(width: 24, height: 24)
                .padding(2)
            }
            .background(.neutral50)
            .cornerRadius(14)
          }
        }
      }

      SDGSelectInput(model: inputModel, onClearTapped: onClearTapped, onTapped: onSelect)
    }
  }
}

#Preview {
  VStack {
    SDGSelectForm(
      title: "타이틀",
      type: .empha,
      inputModel: .init(
        placeholder: "입력",
        inputField: .gray,
        state: .default
      ),
      onRefresh: { },
      onSelect: { }
    )

    SDGSelectForm(
      title: "타이틀",
      iconList: [FormIconModel(image: Image(sdg: .icCommonEdit), tintColor: .neutral400)],
      type: .empha,
      isRequiered: true,
      inputModel: .init(
        placeholder: "입력",
        inputField: .gray,
        state: .default
      ),
      onRefresh: { },
      onSelect: { }
    )

    SDGSelectForm(
      title: "타이틀",
      iconList: [FormIconModel(image: Image(sdg: .icCommonEdit), tintColor: .neutral600)],
      type: .empha,
      isRequiered: true,
      showLabelIc: true,
      showRefreshButton: true,
      inputModel: .init(
        selectedElements: [.init(text: "입력했음")],
        placeholder: "입력",
        inputField: .gray,
        state: .selected,
        showClearIcon: true
      ),
      onRefresh: { },
      onClearTapped: { },
      onSelect: { }
    )

    SDGSelectForm(
      title: "타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 ",
      type: .empha,
      isRequiered: true,
      inputModel: .init(
        selectedElements: [.init(text: "입력했음")],
        placeholder: "입력",
        inputField: .gray,
        state: .selected
      ),
      onRefresh: { },
      onSelect: { }
    )

    SDGSelectForm(
      title: "타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 타이틀 ",
      iconList: [
        FormIconModel(image: Image(sdg: .icCommonEdit), tintColor: .neutral600),
        FormIconModel(image: Image(sdg: .icClip), tintColor: .neutral600)
      ],
      type: .empha,
      inputModel: .init(
        selectedElements: [.init(text: "입력했음")],
        placeholder: "입력",
        inputField: .gray,
        state: .selected
      ),
      onRefresh: { },
      onSelect: { }
    )

    SDGSelectForm(
      title: "imageArea 있는 케이스",
      type: .empha,
      inputModel: .init(
        selectedElements: [.init(text: "입력했음") {
          SDG.Image.icBarcode.image
            .templateIcon(size: 20, color: SDG.Color.neutral700.color)
        }],
        placeholder: "입력",
        inputField: .gray,
        state: .selected
      ),
      onRefresh: { },
      onSelect: { }
    )
  }
  .padding(20)
}
