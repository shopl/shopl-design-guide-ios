//
//  SDGViewConfig.swift
//  ShoplDesignGuide
//
//  Created by Dino on 11/28/25.
//  Copyright © 2025 Shopl. All rights reserved.
//

import SwiftUI

struct SDGViewConfig {
  static func configure() {
    let registry = SDGViewRegistry.shared
    
    registry.register(id: "foundation_color") { SDGColorDemoView() }
    registry.register(id: "foundation_iconography") { SDGIconographyDemoView() }
    registry.register(id: "foundation_spacing") { SDGSpacingDemoView() }
    registry.register(id: "foundation_typo") { SDGTypographyDemoView() }
    registry.register(id: "component_attachment_element") { SDGAttachmentElementDemoView() }
    registry.register(id: "template_rich_text_input") { SDGRichTextInputDemoView() }
    registry.register(id: "component_avatar") { SDGAvatarDemoView() }
    registry.register(id: "component_bottom_button") { SDGBottomButtonDemoView() }
    registry.register(id: "component_box_button") { SDGBoxButtonDemoView() }
    registry.register(id: "component_capsule_button") { SDGCapsuleButtonDemoView() }
    registry.register(id: "component_checkbox") { SDGCheckBoxDemoView() }
    registry.register(id: "component_check_option") { SDGCheckOptionDemoView() }
    registry.register(id: "template_rich_text_toolbar") { SDGRichTextToolbarDemoView() }
    registry.register(id: "component_dropdown") { SDGDropdownDemoView() }
    registry.register(id: "component_floating_button") { SDGFloatingButtonDemoView() }
    registry.register(id: "component_ghost_button") { SDGGhostButtonDemoView() }
    registry.register(id: "component_icon_tab") { SDGIconTabDemoView() }
    registry.register(id: "component_linear_progress") { SDGLinearProgressDemoView() }
    registry.register(id: "component_number_picker") { SDGNumberPickerDemoView() }
    registry.register(id: "component_radio") { SDGRadioDemoView() }
    registry.register(id: "component_scroll_tab") { SDGScrollTabDemoView() }
    let underlineInputControls = SDGUnderlineInputDemoControls()
    registry.register(id: "component_underline_input") {
      SDGUnderlineInputDemoView(controls: underlineInputControls)
    }
    registry.register(id: "template_rich_text_view") { SDGRichTextViewDemoView() }
    registry.register(id: "component_toast") { SDGToastDemoView() }
    registry.register(id: "component_toggle") { SDGToggleDemoView() }
    registry.register(id: "template_dropdown_form") { SDGDropdownFormDemoView() }
    registry.register(id: "template_multi_time_picker") { SDGMultiTimePickerDemoView() }
    registry.register(id: "component_text_navigation") { SDGTextNaviDemoView() }
    let historyControls = SDGBasicHistoryDemoControls()
    registry.register(id: SDGHistoryCatalog.basic.id) {
      SDGBasicHistoryDemoView(controls: historyControls)
    }
    registry.register(id: SDGHistoryCatalog.custom.id) { SDGCustomHistoryDemoView() }
    registry.register(id: "template_mini_list_popup") { SDGMiniListPopupDemoView() }
    
    let bottomSheetControlRegistry = SDGBottomSheetControlRegistry.shared
    bottomSheetControlRegistry.register(id: SDGHistoryCatalog.basic.id) {
      SDGBasicHistoryBottomSheetControls(controls: historyControls)
    }
    bottomSheetControlRegistry.register(id: "component_avatar") {
      SDGAvatarBottomSheetControls()
    }
    bottomSheetControlRegistry.register(id: "component_attachment_element") {
      SDGAttachmentElementBottomSheetControls()
    }
    bottomSheetControlRegistry.register(id: "component_bottom_button") {
      SDGBottomButtonBottomSheetControls()
    }
    bottomSheetControlRegistry.register(id: "component_box_button") {
      SDGBoxButtonBottomSheetControls()
    }
    bottomSheetControlRegistry.register(id: "component_capsule_button") {
      SDGCapsuleButtonBottomSheetControls()
    }
    bottomSheetControlRegistry.register(id: "component_dropdown") {
      SDGDropdownBottomSheetControls()
    }
    bottomSheetControlRegistry.register(id: "component_ghost_button") {
      SDGGhostButtonBottomSheetControls()
    }
    bottomSheetControlRegistry.register(id: "component_icon_tab") {
      SDGIconTabBottomSheetControls()
    }
    bottomSheetControlRegistry.register(id: "component_scroll_tab") {
      SDGScrollTabBottomSheetControls()
    }
    bottomSheetControlRegistry.register(id: "component_underline_input") {
      SDGUnderlineInputBottomSheetControls(controls: underlineInputControls)
    }
  }
}
