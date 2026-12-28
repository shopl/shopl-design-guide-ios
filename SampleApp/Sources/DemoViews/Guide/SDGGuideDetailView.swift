//
//  SDGGuideDetailView.swift
//  ShoplDesignGuide
//
//  Created by Jerry on 6/22/26.
//

import SwiftUI
import ShoplDesignGuide

struct SDGGuideDetailView: View {
  @Environment(\.dismiss) private var dismiss
  @State private var selectedBottomSheetDetent: SDGSampleBottomSheetDetent?
  @State private var bottomSheetHeight: CGFloat = 0
  
  let itemID: String
  let viewID: String
  let onMenuTap: () -> Void
  
  private let catalogRepository: SDGCatalogRepository = DefaultSDGCatalogRepository()
  private let bottomSheetControlRegistry = SDGBottomSheetControlRegistry.shared
  
  private var item: SDGCatalogItem? {
    catalogRepository.catalogItem(id: itemID)
  }
  
  var body: some View {
    ZStack(alignment: .bottom) {
      VStack(spacing: 0) {
        SDGBasicNavi(
          naviType: .pop(
            tintColor: .neutral700,
            onDismiss: {
              dismiss()
            }
          ),
          title: nil,
          backgroundColor: .neutral0,
          buttons: [
            TopNaviButtonOption(
              image: Image(sdg: .icNaviDrawer),
              tintColor: .neutral700,
              touchUpInside: onMenuTap
            )
          ]
        )
        
        ScrollView(showsIndicators: false) {
          VStack(spacing: 0) {
            SDGGuideHeaderView(
              title: item?.title ?? viewID,
              version: version,
              description: item?.subDescription
            )

            Divider(color: .neutral700, option: .init(direction: .horizental, thickness: 1))

            SDGViewRegistry.shared.build(id: viewID)
          }
          .padding(.bottom, hasBottomSheetContent ? bottomSheetHeight : 0)
        }
      }

      if let bottomSheetContent {
        SDGSampleBottomSheet(
          selectedDetent: Binding(
            get: { selectedBottomSheetDetent ?? initialBottomSheetDetent },
            set: { selectedBottomSheetDetent = $0 }
          ),
          detents: [.min, initialBottomSheetDetent, .max],
          onHeightChange: { bottomSheetHeight = $0 }
        ) {
          bottomSheetContent
        }
      }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(Color.neutral0)
    .toolbar(.hidden, for: .navigationBar)
  }

  private var initialBottomSheetDetent: SDGSampleBottomSheetDetent {
    switch viewID {
    case "component_dropdown": return .height(200)
    case "component_underline_input": return .height(256)
    default: return .initial
    }
  }
  
  private var bottomSheetContent: AnyView? {
    bottomSheetControlRegistry.build(id: viewID)
  }
  
  private var hasBottomSheetContent: Bool {
    bottomSheetControlRegistry.contains(id: viewID)
  }
  
  private var version: String? {
    switch itemID {
    case "foundation_color", "foundation_iconography", "foundation_spacing", "foundation_typography":
      return "2.0.0"
    case "component_avatar":
      return SDGAvatar.version
    case "component_attachment_element":
      return SDGAttachmentElement.version
    case "component_bottom_button":
      return SDGBottomButton.version
    case "component_box_button":
      return SDGBoxButton.version
    case "component_capsule_button":
      return SDGCapsuleButton.version
    case "component_checkbox":
      return SDGCheckBox.version
    case "component_check_option":
      return SDGCheckOption.version
    case "component_dropdown":
      return SDGDropdown.version
    case "component_floating_button":
      return SDGFloatingButton.version
    case "component_ghost_button":
      return SDGGhostButton.version
    case "component_icon_tab":
      return SDGIconTab.version
    case "component_linear_progress":
      return SDGLinearProgress.version
    case "component_number_picker":
      return SDGNumberPicker.version
    case "component_radio":
      return SDGRadio.version
    case "component_scroll_tab":
      return SDGScrollTab.version
    case "component_underline_input":
      return SDGUnderlineInput.version
    case "component_toast":
      return SDGToast.version
    case "component_toggle":
      return SDGToggle.version
    case "component_thumbnails":
      return SDGThumbnails.version
    case "component_text_navigation":
      return SDGTextNavi.version
    case "template_dropdown_form":
      return SDGDropdownForm.version
    case SDGHistoryCatalog.basic.id:
      return SDGBasicHistory<EmptyView>.version
    case SDGHistoryCatalog.custom.id:
      return SDGCustomHistory<EmptyView, EmptyView>.version
    case "template_mini_list_popup":
      return SDGMiniListPopup.version
    case "template_multi_time_picker":
      return SDGMultiTimePicker.version
    default:
      return nil
    }
  }
}

private struct SDGGuideHeaderView: View {
  let title: String
  let version: String?
  let description: String?
  
  var body: some View {
    VStack(alignment: .leading, spacing: 6) {
      HStack(alignment: .firstTextBaseline, spacing: 8) {
        Text(sdg: title)
          .typo(.point1_SB, .neutral700)
        
        if let version {
          Text(sdg: version)
            .typo(.body3_SB, .neutral700)
        }
      }
      .frame(maxWidth: .infinity, alignment: .leading)
      
      if let description {
        Text(sdg: description)
          .typo(.body2_R, .neutral700)
          .fixedSize(horizontal: false, vertical: true)
          .frame(maxWidth: .infinity, alignment: .leading)
      }
    }
    .padding(.horizontal, 16)
    .padding(.top, 10)
    .padding(.bottom, 16)
  }
}

#Preview("Foundation") {
  SDGGuideDetailPreviewWrapper(
    itemID: "foundation_color",
    viewID: "foundation_color"
  )
}

#Preview("Box Button Bottom Sheet") {
  SDGGuideDetailPreviewWrapper(
    itemID: "component_box_button",
    viewID: "component_box_button"
  )
}

#Preview("Capsule Button Bottom Sheet") {
  SDGGuideDetailPreviewWrapper(
    itemID: "component_capsule_button",
    viewID: "component_capsule_button"
  )
}

#Preview("Floating Button") {
  SDGGuideDetailPreviewWrapper(
    itemID: "component_floating_button",
    viewID: "component_floating_button"
  )
}

#Preview("Ghost Button Bottom Sheet") {
  SDGGuideDetailPreviewWrapper(
    itemID: "component_ghost_button",
    viewID: "component_ghost_button"
  )
}

#Preview("Scroll Tab Bottom Sheet") {
  SDGGuideDetailPreviewWrapper(
    itemID: "component_scroll_tab",
    viewID: "component_scroll_tab"
  )
}

#Preview("Underline Input") {
  SDGGuideDetailPreviewWrapper(
    itemID: "component_underline_input",
    viewID: "component_underline_input"
  )
}

#Preview("Dropdown") {
  SDGGuideDetailPreviewWrapper(
    itemID: "component_dropdown",
    viewID: "component_dropdown"
  )
}

private struct SDGGuideDetailPreviewWrapper: View {
  let itemID: String
  let viewID: String
  
  init(itemID: String, viewID: String) {
    SDGViewConfig.configure()
    self.itemID = itemID
    self.viewID = viewID
  }
  
  var body: some View {
    SDGGuideDetailView(
      itemID: itemID,
      viewID: viewID,
      onMenuTap: { }
    )
  }
}
