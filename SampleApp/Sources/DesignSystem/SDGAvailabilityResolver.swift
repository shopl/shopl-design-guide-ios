//
//  SDGAvailabilityResolver.swift
//  ShoplDesignGuide
//
//  Created by Jerry on 6/22/26.
//

import Foundation

struct SDGAvailability: Hashable {
  let isImplemented: Bool
  let matchedImplementationNames: [String]
}

protocol SDGAvailabilityResolving {
  func availability(for item: SDGCatalogItem) -> SDGAvailability
}

struct SDGAvailabilityResolver: SDGAvailabilityResolving {
  private let implementedNames: Set<String>
  
  init(implementedNames: Set<String> = SDGImplementationManifest.implementedNames) {
    self.implementedNames = implementedNames
  }
  
  func availability(for item: SDGCatalogItem) -> SDGAvailability {
    let matchedNames = item.allImplementationNames.filter { implementedNames.contains($0) }
    
    return SDGAvailability(
      isImplemented: !matchedNames.isEmpty,
      matchedImplementationNames: matchedNames
    )
  }
}

enum SDGImplementationManifest {
  static let implementedNames: Set<String> = [
    "SDG.Color",
    "SDG.Image",
    "SDG.Typography",
    "SDGAttachmentElement",
    "SDGAvatar",
    "SDGBasicHistory",
    "SDGBasicNavi",
    "SDGBottomButton",
    "SDGBottomPopup",
    "SDGBoxBadge",
    "SDGBoxButton",
    "SDGBoxSearch",
    "SDGBoxTab",
    "SDGButtonHeader",
    "SDGCapsuleBadge",
    "SDGCapsuleButton",
    "SDGCapsuleSearch",
    "SDGCategoryNavi",
    "SDGCategorySearch",
    "SDGCenterPopup",
    "SDGCheckBox",
    "SDGCheckBoxLabel",
    "SDGCheckOption",
    "SDGCircularProgress",
    "SDGConfirmPopup",
    "SDGCornerRadius",
    "SDGDeletePopup",
    "SDGDotIndicator",
    "SDGDotProgress",
    "SDGDropdown",
    "SDGDropdownForm",
    "SDGFixedTab",
    "SDGFixedTextForm",
    "SDGFixedTextInput",
    "SDGFloatingButton",
    "SDGGhostButton",
    "SDGHistoryHeader",
    "SDGCustomHistory",
    "SDGIconHeader",
    "SDGIconLabel",
    "SDGIconPopup",
    "SDGIconTab",
    "SDGInfoPopup",
    "SDGRichTextInput",
    "SDGInputPopup",
    "SDGLinearProgress",
    "SDGListHeaderLabel",
    "SDGLoginInput",
    "SDGMiniListPopup",
    "SDGMiniProfile",
    "SDGMultiTimePicker",
    "SDGNaviFilterChip",
    "SDGNumberIndicator",
    "SDGNumberPicker",
    "SDGRichTextView",
    "SDGProgressView",
    "SDGRadio",
    "SDGRadioLabel",
    "SDGScrollTab",
    "SDGSearchNavi",
    "SDGSecondProfile",
    "SDGSegment",
    "SDGSelectForm",
    "SDGSimpleInput",
    "SDGSimpleTextForm",
    "SDGSpacing",
    "SDGSystemProgress",
    "SDGTextIndicator",
    "SDGTextNavi",
    "SDGThumbnails",
    "SDGTimePicker",
    "SDGTimeSelectForm",
    "SDGTimeSelectInput",
    "SDGToast",
    "SDGToggle",
    "SDGTooltipDirection",
    "SDGRichTextToolbar",
    "SDGTooltipSpec",
    "SDGUnderlineInput",
    "View.systemProgress",
    "View.toast",
    "View.tooltip"
  ]
}
