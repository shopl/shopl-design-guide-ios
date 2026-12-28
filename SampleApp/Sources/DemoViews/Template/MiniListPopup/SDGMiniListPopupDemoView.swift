//
//  SDGMiniListPopupDemoView.swift
//  shopl-design-guide-ios
//
//  Created by bb on 12/23/26.
//

import SwiftUI
import ShoplDesignGuide

/// Mini List Popup의 Label 상태(Default / Selected / Delete)와 Body 개수별 표시를 확인한다.
/// 선택 결과는 샘플 화면의 상태만 바꾸며 실제 API 요청은 하지 않는다.
struct SDGMiniListPopupDemoView: View {
  private enum Sample: String, CaseIterable, Identifiable {
    case state
    case twoBodies
    case fiveBodies

    var id: String { rawValue }

    var title: String {
      switch self {
      case .state: return "State · Default / Selected / Delete"
      case .twoBodies: return "Body 2개"
      case .fiveBodies: return "Body 5개 (최대)"
      }
    }

    var items: [SDGMiniListPopup.Item] {
      switch self {
      case .state:
        return [
          .init(id: "default", title: "Default", state: .default),
          .init(id: "selected", title: "Selected", state: .selected),
          .init(id: "delete", title: "Delete", state: .delete)
        ]
      case .twoBodies:
        return [
          .init(id: "representative", title: "대표 사진으로 지정", state: .default),
          .init(id: "delete", title: "삭제", state: .delete)
        ]
      case .fiveBodies:
        return [
          .init(id: "label1", title: "Label 1", state: .selected),
          .init(id: "label2", title: "Label 2", state: .default),
          .init(id: "label3", title: "Label 3", state: .default),
          .init(id: "label4", title: "Label 4", state: .default),
          .init(
            id: "long",
            title: "Label이 길어지면 최대 2줄까지 표시하고 말줄임 처리합니다.",
            state: .default
          )
        ]
      }
    }
  }

  @State private var presentedSample: Sample?
  @State private var lastSelection = "더보기 버튼을 눌러 항목을 선택해 보세요."

  private let options = SDGMiniListPopup.PresentationOptions(
    sourceSpacing: 8,
    screenInsets: .init(top: 16, left: 16, bottom: 16, right: 16)
  )

  var body: some View {
    VStack(alignment: .leading, spacing: 24) {
      Text(lastSelection)
        .typo(.body2_R, .primary400)

      ForEach(Sample.allCases) { sample in
        HStack {
          Text(sample.title)
            .typo(.body1_SB, .neutral700)
          Spacer()
          moreButton(sample)
        }
      }
    }
    .padding(16)
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  private func moreButton(_ sample: Sample) -> some View {
    Button {
      presentedSample = presentedSample == sample ? nil : sample
    } label: {
      SDG.Image.icCommonMore.image
        .resizable()
        .renderingMode(.template)
        .foregroundStyle(SDG.Color.neutral700.color)
        .frame(width: 14, height: 14)
        .frame(width: 36, height: 36)
        .background(SDG.Color.neutral100.color)
        .clipShape(Circle())
    }
    .buttonStyle(.plain)
    .miniListPopup(
      isPresented: presentedSample == sample,
      items: sample.items,
      options: options,
      onSelect: { id in
        let title = sample.items.first(where: { $0.id == id })?.title ?? id
        lastSelection = "'\(title)' 선택"
      },
      onDismiss: {
        if presentedSample == sample { presentedSample = nil }
      }
    )
  }
}

#Preview {
  SDGMiniListPopupDemoView()
}
