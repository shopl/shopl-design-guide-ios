// swiftlint:disable all
// swift-format-ignore-file
// swiftformat:disable all
// Generated using tuist — https://github.com/tuist/tuist

import SwiftUI
import UIKit

// 번들 위치 찾기
private class DesignSystemBundleAnchor {}
private let dsBundle = Bundle(for: DesignSystemBundleAnchor.self)

// MARK: - 🖍️ Recursive Macros

// MARK: - 🧱 SDG Namespace

public enum SDG {
    
    // MARK: - Image Resource Struct
    public struct Image: Equatable, Sendable {
        public let name: String
        public let bundle: Bundle
        
        public init(name: String, bundle: Bundle) {
            self.name = name
            self.bundle = bundle
        }
    }

    // MARK: - Color Resource Struct
    public struct Color: Equatable, Sendable {
        public let name: String
        public let bundle: Bundle
        
        public init(name: String, bundle: Bundle) {
            self.name = name
            self.bundle = bundle
        }
    }
    
    public struct Font: Equatable {
        private init() { }
    }
}

// MARK: - Conversion Helpers

public extension SDG.Image {
    var image: SwiftUI.Image {
        SwiftUI.Image(sdg: self)
    }
    
    var uiImage: UIKit.UIImage {
        UIKit.UIImage(sdg: self)
    }
}

public extension SDG.Color {
    var color: SwiftUI.Color {
        SwiftUI.Color(self)
    }
    
    var uiColor: UIKit.UIColor {
        UIKit.UIColor(sdg: self)
    }
}


// MARK: - 🖼️ Image Extensions

public extension SDG.Image {
    static let bold = SDG.Image(name: "Bold", bundle: dsBundle)
    static let bulletList = SDG.Image(name: "Bullet List", bundle: dsBundle)
    static let centerAlign = SDG.Image(name: "Center Align", bundle: dsBundle)
    static let h1 = SDG.Image(name: "H1", bundle: dsBundle)
    static let h2 = SDG.Image(name: "H2", bundle: dsBundle)
    static let h3 = SDG.Image(name: "H3", bundle: dsBundle)
    static let highlight = SDG.Image(name: "Highlight", bundle: dsBundle)
    static let indent = SDG.Image(name: "Indent", bundle: dsBundle)
    static let italic = SDG.Image(name: "Italic", bundle: dsBundle)
    static let justify = SDG.Image(name: "Justify", bundle: dsBundle)
    static let leftAlign = SDG.Image(name: "Left Align", bundle: dsBundle)
    static let link = SDG.Image(name: "Link", bundle: dsBundle)
    static let numberList = SDG.Image(name: "Number List", bundle: dsBundle)
    static let redo = SDG.Image(name: "Redo", bundle: dsBundle)
    static let rightAlign = SDG.Image(name: "Right Align", bundle: dsBundle)
    static let strikethrough = SDG.Image(name: "Strikethrough", bundle: dsBundle)
    static let underline = SDG.Image(name: "Underline", bundle: dsBundle)
    static let undo = SDG.Image(name: "Undo", bundle: dsBundle)
    static let adminBadge = SDG.Image(name: "admin_badge", bundle: dsBundle)
    static let avatarEmpty = SDG.Image(name: "avatar_empty", bundle: dsBundle)
    static let avatarEmptyDot = SDG.Image(name: "avatar_empty_dot", bundle: dsBundle)
    static let emptyChat = SDG.Image(name: "empty_chat", bundle: dsBundle)
    static let emptyComment = SDG.Image(name: "empty_comment", bundle: dsBundle)
    static let emptyContents = SDG.Image(name: "empty_contents", bundle: dsBundle)
    static let emptyData = SDG.Image(name: "empty_data", bundle: dsBundle)
    static let emptyIllustSad = SDG.Image(name: "empty_illust_sad", bundle: dsBundle)
    static let emptySchedule = SDG.Image(name: "empty_schedule", bundle: dsBundle)
    static let emptySearch = SDG.Image(name: "empty_search", bundle: dsBundle)
    static let emptySelect = SDG.Image(name: "empty_select", bundle: dsBundle)
    static let emptyUser = SDG.Image(name: "empty_user", bundle: dsBundle)
    static let emptyWorkplace = SDG.Image(name: "empty_workplace", bundle: dsBundle)
    static let icAddPlus = SDG.Image(name: "ic_add_plus", bundle: dsBundle)
    static let icAlignBold = SDG.Image(name: "ic_align_bold", bundle: dsBundle)
    static let icAligndown = SDG.Image(name: "ic_aligndown", bundle: dsBundle)
    static let icAlignup = SDG.Image(name: "ic_alignup", bundle: dsBundle)
    static let icAll = SDG.Image(name: "ic_all", bundle: dsBundle)
    static let icAllbold = SDG.Image(name: "ic_allbold", bundle: dsBundle)
    static let icBan = SDG.Image(name: "ic_ban", bundle: dsBundle)
    static let icBarcode = SDG.Image(name: "ic_barcode", bundle: dsBundle)
    static let icChecker = SDG.Image(name: "ic_checker", bundle: dsBundle)
    static let icCirclewarning = SDG.Image(name: "ic_circlewarning", bundle: dsBundle)
    static let icClip = SDG.Image(name: "ic_clip", bundle: dsBundle)
    static let icCommon = SDG.Image(name: "ic_common_+", bundle: dsBundle)
    static let icCommonS = SDG.Image(name: "ic_common_+_s", bundle: dsBundle)
    static let icCommonBullet = SDG.Image(name: "ic_common_bullet", bundle: dsBundle)
    static let icCommonCancel = SDG.Image(name: "ic_common_cancel", bundle: dsBundle)
    static let icCommonCautionS = SDG.Image(name: "ic_common_caution_s", bundle: dsBundle)
    static let icCommonCheckS = SDG.Image(name: "ic_common_check_s", bundle: dsBundle)
    static let icCommonCheckbold = SDG.Image(name: "ic_common_checkbold", bundle: dsBundle)
    static let icCommonChecksbold = SDG.Image(name: "ic_common_checksbold", bundle: dsBundle)
    static let icCommonChecksolid = SDG.Image(name: "ic_common_checksolid", bundle: dsBundle)
    static let icCommonCircleS = SDG.Image(name: "ic_common_circle_s", bundle: dsBundle)
    static let icCommonCircleXs = SDG.Image(name: "ic_common_circle_xs", bundle: dsBundle)
    static let icCommonCompany = SDG.Image(name: "ic_common_company", bundle: dsBundle)
    static let icCommonDistributor = SDG.Image(name: "ic_common_distributor", bundle: dsBundle)
    static let icCommonDropdown = SDG.Image(name: "ic_common_dropdown", bundle: dsBundle)
    static let icCommonDropdownS = SDG.Image(name: "ic_common_dropdown_s", bundle: dsBundle)
    static let icCommonDropup = SDG.Image(name: "ic_common_dropup", bundle: dsBundle)
    static let icCommonDropupS = SDG.Image(name: "ic_common_dropup_s", bundle: dsBundle)
    static let icCommonEdit = SDG.Image(name: "ic_common_edit", bundle: dsBundle)
    static let icCommonGo = SDG.Image(name: "ic_common_go", bundle: dsBundle)
    static let icCommonGps = SDG.Image(name: "ic_common_gps", bundle: dsBundle)
    static let icCommonGroup = SDG.Image(name: "ic_common_group", bundle: dsBundle)
    static let icCommonHelp2 = SDG.Image(name: "ic_common_help2", bundle: dsBundle)
    static let icCommonIn = SDG.Image(name: "ic_common_in", bundle: dsBundle)
    static let icCommonList = SDG.Image(name: "ic_common_list", bundle: dsBundle)
    static let icCommonMail = SDG.Image(name: "ic_common_mail", bundle: dsBundle)
    static let icCommonMembers = SDG.Image(name: "ic_common_members", bundle: dsBundle)
    static let icCommonMemo = SDG.Image(name: "ic_common_memo", bundle: dsBundle)
    static let icCommonMinus = SDG.Image(name: "ic_common_minus", bundle: dsBundle)
    static let icCommonMore = SDG.Image(name: "ic_common_more", bundle: dsBundle)
    static let icCommonNext = SDG.Image(name: "ic_common_next", bundle: dsBundle)
    static let icCommonNextS = SDG.Image(name: "ic_common_next_s", bundle: dsBundle)
    static let icCommonPaper = SDG.Image(name: "ic_common_paper", bundle: dsBundle)
    static let icCommonPhoto = SDG.Image(name: "ic_common_photo", bundle: dsBundle)
    static let icCommonPlay = SDG.Image(name: "ic_common_play", bundle: dsBundle)
    static let icCommonPlusS = SDG.Image(name: "ic_common_plus_s", bundle: dsBundle)
    static let icCommonPosition = SDG.Image(name: "ic_common_position", bundle: dsBundle)
    static let icCommonPrev = SDG.Image(name: "ic_common_prev", bundle: dsBundle)
    static let icCommonQr = SDG.Image(name: "ic_common_qr", bundle: dsBundle)
    static let icCommonRefresh = SDG.Image(name: "ic_common_refresh", bundle: dsBundle)
    static let icCommonRefreshS = SDG.Image(name: "ic_common_refresh_s", bundle: dsBundle)
    static let icCommonRequired = SDG.Image(name: "ic_common_required", bundle: dsBundle)
    static let icCommonRest = SDG.Image(name: "ic_common_rest", bundle: dsBundle)
    static let icCommonSchedule = SDG.Image(name: "ic_common_schedule", bundle: dsBundle)
    static let icCommonSearch = SDG.Image(name: "ic_common_search", bundle: dsBundle)
    static let icCommonSettings = SDG.Image(name: "ic_common_settings", bundle: dsBundle)
    static let icCommonSignal = SDG.Image(name: "ic_common_signal", bundle: dsBundle)
    static let icCommonStaff = SDG.Image(name: "ic_common_staff", bundle: dsBundle)
    static let icCommonStaffS = SDG.Image(name: "ic_common_staff_s", bundle: dsBundle)
    static let icCommonTime = SDG.Image(name: "ic_common_time", bundle: dsBundle)
    static let icCommonTrash = SDG.Image(name: "ic_common_trash", bundle: dsBundle)
    static let icCommonTree = SDG.Image(name: "ic_common_tree", bundle: dsBundle)
    static let icCommonTriangledown = SDG.Image(name: "ic_common_triangledown", bundle: dsBundle)
    static let icCommonTriangleup = SDG.Image(name: "ic_common_triangleup", bundle: dsBundle)
    static let icCommonWarning = SDG.Image(name: "ic_common_warning", bundle: dsBundle)
    static let icCommonWifi = SDG.Image(name: "ic_common_wifi", bundle: dsBundle)
    static let icCommonX = SDG.Image(name: "ic_common_x", bundle: dsBundle)
    static let icCommonXbold = SDG.Image(name: "ic_common_xbold", bundle: dsBundle)
    static let icCopy = SDG.Image(name: "ic_copy", bundle: dsBundle)
    static let icCopyM = SDG.Image(name: "ic_copy_m", bundle: dsBundle)
    static let icCrownSolid = SDG.Image(name: "ic_crown_solid", bundle: dsBundle)
    static let icDashPerson = SDG.Image(name: "ic_dash_person", bundle: dsBundle)
    static let icDepth = SDG.Image(name: "ic_depth", bundle: dsBundle)
    static let icDetailEmptyInfo = SDG.Image(name: "ic_detail_empty_info", bundle: dsBundle)
    static let icDrawerAttendance = SDG.Image(name: "ic_drawer_attendance", bundle: dsBundle)
    static let icEmptyData = SDG.Image(name: "ic_empty_data", bundle: dsBundle)
    static let icEtcArrow = SDG.Image(name: "ic_etc_arrow", bundle: dsBundle)
    static let icEtcFilter = SDG.Image(name: "ic_etc_filter", bundle: dsBundle)
    static let icEtcPincheck = SDG.Image(name: "ic_etc_pincheck", bundle: dsBundle)
    static let icEtcWorkplaceadd = SDG.Image(name: "ic_etc_workplaceadd", bundle: dsBundle)
    static let icEtcZoomin = SDG.Image(name: "ic_etc_zoomin", bundle: dsBundle)
    static let icEtcZoomout = SDG.Image(name: "ic_etc_zoomout", bundle: dsBundle)
    static let icFire = SDG.Image(name: "ic_fire", bundle: dsBundle)
    static let icGradeEmpty = SDG.Image(name: "ic_grade_empty", bundle: dsBundle)
    static let icHide = SDG.Image(name: "ic_hide", bundle: dsBundle)
    static let icHomeAsset = SDG.Image(name: "ic_home_asset", bundle: dsBundle)
    static let icHomeIncentive = SDG.Image(name: "ic_home_incentive", bundle: dsBundle)
    static let icI2 = SDG.Image(name: "ic_i2", bundle: dsBundle)
    static let icInputDelete = SDG.Image(name: "ic_input_delete", bundle: dsBundle)
    static let icInside = SDG.Image(name: "ic_inside", bundle: dsBundle)
    static let icLoginCode = SDG.Image(name: "ic_login_code", bundle: dsBundle)
    static let icLoginCompany = SDG.Image(name: "ic_login_company", bundle: dsBundle)
    static let icMenuAsset = SDG.Image(name: "ic_menu_asset", bundle: dsBundle)
    static let icMenuAssign = SDG.Image(name: "ic_menu_assign", bundle: dsBundle)
    static let icMenuAttendance = SDG.Image(name: "ic_menu_attendance", bundle: dsBundle)
    static let icMenuDisplay = SDG.Image(name: "ic_menu_display", bundle: dsBundle)
    static let icMenuIncentive = SDG.Image(name: "ic_menu_incentive", bundle: dsBundle)
    static let icMenuInventory = SDG.Image(name: "ic_menu_inventory", bundle: dsBundle)
    static let icMenuMember = SDG.Image(name: "ic_menu_member", bundle: dsBundle)
    static let icMenuMembers = SDG.Image(name: "ic_menu_members", bundle: dsBundle)
    static let icMenuPrice = SDG.Image(name: "ic_menu_price", bundle: dsBundle)
    static let icMenuSales = SDG.Image(name: "ic_menu_sales", bundle: dsBundle)
    static let icMenuWorkplace = SDG.Image(name: "ic_menu_workplace", bundle: dsBundle)
    static let icMonth = SDG.Image(name: "ic_month", bundle: dsBundle)
    static let icMore = SDG.Image(name: "ic_more", bundle: dsBundle)
    static let icNaviBack = SDG.Image(name: "ic_navi_back", bundle: dsBundle)
    static let icNaviChat = SDG.Image(name: "ic_navi_chat", bundle: dsBundle)
    static let icNaviCheck = SDG.Image(name: "ic_navi_check", bundle: dsBundle)
    static let icNaviClose = SDG.Image(name: "ic_navi_close", bundle: dsBundle)
    static let icNaviDrawer = SDG.Image(name: "ic_navi_drawer", bundle: dsBundle)
    static let icNaviFilter = SDG.Image(name: "ic_navi_filter", bundle: dsBundle)
    static let icNaviHelp = SDG.Image(name: "ic_navi_help", bundle: dsBundle)
    static let icNaviInviteResend = SDG.Image(name: "ic_navi_invite_resend", bundle: dsBundle)
    static let icNaviLinestar = SDG.Image(name: "ic_navi_linestar", bundle: dsBundle)
    static let icNaviLink = SDG.Image(name: "ic_navi_link", bundle: dsBundle)
    static let icNaviMembers = SDG.Image(name: "ic_navi_members", bundle: dsBundle)
    static let icNaviMode = SDG.Image(name: "ic_navi_mode", bundle: dsBundle)
    static let icNaviSearch = SDG.Image(name: "ic_navi_search", bundle: dsBundle)
    static let icNaviShare = SDG.Image(name: "ic_navi_share", bundle: dsBundle)
    static let icNaviSolidstar = SDG.Image(name: "ic_navi_solidstar", bundle: dsBundle)
    static let icNaviTemporary = SDG.Image(name: "ic_navi_temporary", bundle: dsBundle)
    static let icNetwork = SDG.Image(name: "ic_network", bundle: dsBundle)
    static let icNoti = SDG.Image(name: "ic_noti", bundle: dsBundle)
    static let icOrganization = SDG.Image(name: "ic_organization", bundle: dsBundle)
    static let icOt = SDG.Image(name: "ic_ot", bundle: dsBundle)
    static let icProgress = SDG.Image(name: "ic_progress", bundle: dsBundle)
    static let icRemoveM = SDG.Image(name: "ic_remove_m", bundle: dsBundle)
    static let icRetry = SDG.Image(name: "ic_retry", bundle: dsBundle)
    static let icSearchtext = SDG.Image(name: "ic_searchtext", bundle: dsBundle)
    static let icShining = SDG.Image(name: "ic_shining", bundle: dsBundle)
    static let icStar = SDG.Image(name: "ic_star", bundle: dsBundle)
    static let icStarSolid = SDG.Image(name: "ic_star_solid", bundle: dsBundle)
    static let icSubgroupCheck = SDG.Image(name: "ic_subgroup_check", bundle: dsBundle)
    static let icToolbarBack = SDG.Image(name: "ic_toolbar_back", bundle: dsBundle)
    static let icTypeActiveMember = SDG.Image(name: "ic_type_active_member", bundle: dsBundle)
    static let icTypeBarcode = SDG.Image(name: "ic_type_barcode", bundle: dsBundle)
    static let icTypeBrand = SDG.Image(name: "ic_type_brand", bundle: dsBundle)
    static let icTypeCamera = SDG.Image(name: "ic_type_camera", bundle: dsBundle)
    static let icTypeChecklist = SDG.Image(name: "ic_type_checklist", bundle: dsBundle)
    static let icTypeCustomDropdown = SDG.Image(name: "ic_type_custom_dropdown", bundle: dsBundle)
    static let icTypeDate = SDG.Image(name: "ic_type_date", bundle: dsBundle)
    static let icTypeDisributor = SDG.Image(name: "ic_type_disributor", bundle: dsBundle)
    static let icTypeDocument = SDG.Image(name: "ic_type_document", bundle: dsBundle)
    static let icTypeDropdown = SDG.Image(name: "ic_type_dropdown", bundle: dsBundle)
    static let icTypeDuration = SDG.Image(name: "ic_type_duration", bundle: dsBundle)
    static let icTypeGridtext = SDG.Image(name: "ic_type_gridtext", bundle: dsBundle)
    static let icTypeMember = SDG.Image(name: "ic_type_member", bundle: dsBundle)
    static let icTypeMulti = SDG.Image(name: "ic_type_multi", bundle: dsBundle)
    static let icTypeMultitext = SDG.Image(name: "ic_type_multitext", bundle: dsBundle)
    static let icTypePeriod = SDG.Image(name: "ic_type_period", bundle: dsBundle)
    static let icTypePhoto = SDG.Image(name: "ic_type_photo", bundle: dsBundle)
    static let icTypeRadio = SDG.Image(name: "ic_type_radio", bundle: dsBundle)
    static let icTypeScan = SDG.Image(name: "ic_type_scan", bundle: dsBundle)
    static let icTypeSign = SDG.Image(name: "ic_type_sign", bundle: dsBundle)
    static let icTypeSingletext = SDG.Image(name: "ic_type_singletext", bundle: dsBundle)
    static let icTypeText = SDG.Image(name: "ic_type_text", bundle: dsBundle)
    static let icTypeTime = SDG.Image(name: "ic_type_time", bundle: dsBundle)
    static let icTypeVideo = SDG.Image(name: "ic_type_video", bundle: dsBundle)
    static let icTypeWorkplace = SDG.Image(name: "ic_type_workplace", bundle: dsBundle)
    static let icTypeYesno = SDG.Image(name: "ic_type_yesno", bundle: dsBundle)
    static let icView = SDG.Image(name: "ic_view", bundle: dsBundle)
    static let icWarning = SDG.Image(name: "ic_warning", bundle: dsBundle)
    static let icWeek = SDG.Image(name: "ic_week", bundle: dsBundle)
    static let icWriter = SDG.Image(name: "ic_writer", bundle: dsBundle)
    static let icons = SDG.Image(name: "icons", bundle: dsBundle)
    static let imgAsset = SDG.Image(name: "img_asset", bundle: dsBundle)
    static let leaderBadge = SDG.Image(name: "leader_badge", bundle: dsBundle)
    static let mapMypin = SDG.Image(name: "map_mypin", bundle: dsBundle)
    static let mapPin = SDG.Image(name: "map_pin", bundle: dsBundle)
    static let popupWarning = SDG.Image(name: "popup_warning", bundle: dsBundle)
    static let profileSmall = SDG.Image(name: "profile_small", bundle: dsBundle)
}

public extension SwiftUI.Image {
    /// 사용법: Image(sdg: .iconName)
    init(sdg resource: SDG.Image) {
        self.init(resource.name, bundle: resource.bundle)
    }
}

public extension UIImage {
    /// 사용법: UIImage(sdg: .iconName)
    convenience init(sdg resource: SDG.Image) {
        self.init(named: resource.name, in: resource.bundle, compatibleWith: nil)!
    }
}


// MARK: - 🎨 Color Extensions

public extension SDG.Color {
    static let primary200 = SDG.Color(name: "Primary200", bundle: dsBundle)
    static let primary300_10 = SDG.Color(name: "Primary300-10", bundle: dsBundle)
    static let primary300 = SDG.Color(name: "Primary300", bundle: dsBundle)
    static let primary400 = SDG.Color(name: "Primary400", bundle: dsBundle)
    static let primary50 = SDG.Color(name: "Primary50", bundle: dsBundle)
    static let secondary200 = SDG.Color(name: "Secondary200", bundle: dsBundle)
    static let secondary300_10 = SDG.Color(name: "Secondary300-10", bundle: dsBundle)
    static let secondary300 = SDG.Color(name: "Secondary300", bundle: dsBundle)
    static let secondary400_10 = SDG.Color(name: "Secondary400-10", bundle: dsBundle)
    static let secondary400 = SDG.Color(name: "Secondary400", bundle: dsBundle)
    static let secondary50 = SDG.Color(name: "Secondary50", bundle: dsBundle)
    static let info = SDG.Color(name: "Info", bundle: dsBundle)
    static let neutral0_10 = SDG.Color(name: "Neutral0-10", bundle: dsBundle)
    static let neutral0 = SDG.Color(name: "Neutral0", bundle: dsBundle)
    static let neutral100_10 = SDG.Color(name: "Neutral100-10", bundle: dsBundle)
    static let neutral100 = SDG.Color(name: "Neutral100", bundle: dsBundle)
    static let neutral150_10 = SDG.Color(name: "Neutral150-10", bundle: dsBundle)
    static let neutral150 = SDG.Color(name: "Neutral150", bundle: dsBundle)
    static let neutral200_10 = SDG.Color(name: "Neutral200-10", bundle: dsBundle)
    static let neutral200 = SDG.Color(name: "Neutral200", bundle: dsBundle)
    static let neutral250_10 = SDG.Color(name: "Neutral250-10", bundle: dsBundle)
    static let neutral250 = SDG.Color(name: "Neutral250", bundle: dsBundle)
    static let neutral300_10 = SDG.Color(name: "Neutral300-10", bundle: dsBundle)
    static let neutral300 = SDG.Color(name: "Neutral300", bundle: dsBundle)
    static let neutral350_10 = SDG.Color(name: "Neutral350-10", bundle: dsBundle)
    static let neutral350 = SDG.Color(name: "Neutral350", bundle: dsBundle)
    static let neutral400_10 = SDG.Color(name: "Neutral400-10", bundle: dsBundle)
    static let neutral400 = SDG.Color(name: "Neutral400", bundle: dsBundle)
    static let neutral50_10 = SDG.Color(name: "Neutral50-10", bundle: dsBundle)
    static let neutral50 = SDG.Color(name: "Neutral50", bundle: dsBundle)
    static let neutral500_10 = SDG.Color(name: "Neutral500-10", bundle: dsBundle)
    static let neutral500 = SDG.Color(name: "Neutral500", bundle: dsBundle)
    static let neutral600_10 = SDG.Color(name: "Neutral600-10", bundle: dsBundle)
    static let neutral600 = SDG.Color(name: "Neutral600", bundle: dsBundle)
    static let neutral700_10 = SDG.Color(name: "Neutral700-10", bundle: dsBundle)
    static let neutral700 = SDG.Color(name: "Neutral700", bundle: dsBundle)
    static let neutral900_10 = SDG.Color(name: "Neutral900-10", bundle: dsBundle)
    static let neutral900 = SDG.Color(name: "Neutral900", bundle: dsBundle)
    static let red300_10 = SDG.Color(name: "Red300-10", bundle: dsBundle)
    static let red300 = SDG.Color(name: "Red300", bundle: dsBundle)
    static let red350 = SDG.Color(name: "Red350", bundle: dsBundle)
    static let red400 = SDG.Color(name: "Red400", bundle: dsBundle)
    static let red50 = SDG.Color(name: "Red50", bundle: dsBundle)
    static let sdgGreen_10 = SDG.Color(name: "SDGGreen-10", bundle: dsBundle)
    static let sdgGreen = SDG.Color(name: "SDGGreen", bundle: dsBundle)
    static let sdgPurple_10 = SDG.Color(name: "SDGPurple-10", bundle: dsBundle)
    static let sdgPurple = SDG.Color(name: "SDGPurple", bundle: dsBundle)
    static let sdgYellow_10 = SDG.Color(name: "SDGYellow-10", bundle: dsBundle)
    static let sdgYellow = SDG.Color(name: "SDGYellow", bundle: dsBundle)
    static let sdgBlack_40 = SDG.Color(name: "SDGBlack-40", bundle: dsBundle)
    static let sdgBlack_70 = SDG.Color(name: "SDGBlack-70", bundle: dsBundle)
    static let sdgCoolGray = SDG.Color(name: "SDGCoolGray", bundle: dsBundle)
    static let sdgLemon = SDG.Color(name: "SDGLemon", bundle: dsBundle)
    static let sdgOrange = SDG.Color(name: "SDGOrange", bundle: dsBundle)
    static let sdgRedPurple = SDG.Color(name: "SDGRedPurple", bundle: dsBundle)
    static let sdgSpecialPink = SDG.Color(name: "SDGSpecialPink", bundle: dsBundle)
    static let sdgWhite_40 = SDG.Color(name: "SDGWhite-40", bundle: dsBundle)
    static let sdgWhite_80 = SDG.Color(name: "SDGWhite-80", bundle: dsBundle)
    static let sdgYellowGreen = SDG.Color(name: "SDGYellowGreen", bundle: dsBundle)
}

public extension SwiftUI.Color {
    /// 내부 전용 생성자
    internal init(_ resource: SDG.Color) {
        self.init(resource.name, bundle: resource.bundle)
    }

    /// 사용법: Color.neutral100
    static let primary200 = SwiftUI.Color(SDG.Color.primary200)
    static let primary300_10 = SwiftUI.Color(SDG.Color.primary300_10)
    static let primary300 = SwiftUI.Color(SDG.Color.primary300)
    static let primary400 = SwiftUI.Color(SDG.Color.primary400)
    static let primary50 = SwiftUI.Color(SDG.Color.primary50)
    static let secondary200 = SwiftUI.Color(SDG.Color.secondary200)
    static let secondary300_10 = SwiftUI.Color(SDG.Color.secondary300_10)
    static let secondary300 = SwiftUI.Color(SDG.Color.secondary300)
    static let secondary400_10 = SwiftUI.Color(SDG.Color.secondary400_10)
    static let secondary400 = SwiftUI.Color(SDG.Color.secondary400)
    static let secondary50 = SwiftUI.Color(SDG.Color.secondary50)
    static let info = SwiftUI.Color(SDG.Color.info)
    static let neutral0_10 = SwiftUI.Color(SDG.Color.neutral0_10)
    static let neutral0 = SwiftUI.Color(SDG.Color.neutral0)
    static let neutral100_10 = SwiftUI.Color(SDG.Color.neutral100_10)
    static let neutral100 = SwiftUI.Color(SDG.Color.neutral100)
    static let neutral150_10 = SwiftUI.Color(SDG.Color.neutral150_10)
    static let neutral150 = SwiftUI.Color(SDG.Color.neutral150)
    static let neutral200_10 = SwiftUI.Color(SDG.Color.neutral200_10)
    static let neutral200 = SwiftUI.Color(SDG.Color.neutral200)
    static let neutral250_10 = SwiftUI.Color(SDG.Color.neutral250_10)
    static let neutral250 = SwiftUI.Color(SDG.Color.neutral250)
    static let neutral300_10 = SwiftUI.Color(SDG.Color.neutral300_10)
    static let neutral300 = SwiftUI.Color(SDG.Color.neutral300)
    static let neutral350_10 = SwiftUI.Color(SDG.Color.neutral350_10)
    static let neutral350 = SwiftUI.Color(SDG.Color.neutral350)
    static let neutral400_10 = SwiftUI.Color(SDG.Color.neutral400_10)
    static let neutral400 = SwiftUI.Color(SDG.Color.neutral400)
    static let neutral50_10 = SwiftUI.Color(SDG.Color.neutral50_10)
    static let neutral50 = SwiftUI.Color(SDG.Color.neutral50)
    static let neutral500_10 = SwiftUI.Color(SDG.Color.neutral500_10)
    static let neutral500 = SwiftUI.Color(SDG.Color.neutral500)
    static let neutral600_10 = SwiftUI.Color(SDG.Color.neutral600_10)
    static let neutral600 = SwiftUI.Color(SDG.Color.neutral600)
    static let neutral700_10 = SwiftUI.Color(SDG.Color.neutral700_10)
    static let neutral700 = SwiftUI.Color(SDG.Color.neutral700)
    static let neutral900_10 = SwiftUI.Color(SDG.Color.neutral900_10)
    static let neutral900 = SwiftUI.Color(SDG.Color.neutral900)
    static let red300_10 = SwiftUI.Color(SDG.Color.red300_10)
    static let red300 = SwiftUI.Color(SDG.Color.red300)
    static let red350 = SwiftUI.Color(SDG.Color.red350)
    static let red400 = SwiftUI.Color(SDG.Color.red400)
    static let red50 = SwiftUI.Color(SDG.Color.red50)
    static let sdgGreen_10 = SwiftUI.Color(SDG.Color.sdgGreen_10)
    static let sdgGreen = SwiftUI.Color(SDG.Color.sdgGreen)
    static let sdgPurple_10 = SwiftUI.Color(SDG.Color.sdgPurple_10)
    static let sdgPurple = SwiftUI.Color(SDG.Color.sdgPurple)
    static let sdgYellow_10 = SwiftUI.Color(SDG.Color.sdgYellow_10)
    static let sdgYellow = SwiftUI.Color(SDG.Color.sdgYellow)
    static let sdgBlack_40 = SwiftUI.Color(SDG.Color.sdgBlack_40)
    static let sdgBlack_70 = SwiftUI.Color(SDG.Color.sdgBlack_70)
    static let sdgCoolGray = SwiftUI.Color(SDG.Color.sdgCoolGray)
    static let sdgLemon = SwiftUI.Color(SDG.Color.sdgLemon)
    static let sdgOrange = SwiftUI.Color(SDG.Color.sdgOrange)
    static let sdgRedPurple = SwiftUI.Color(SDG.Color.sdgRedPurple)
    static let sdgSpecialPink = SwiftUI.Color(SDG.Color.sdgSpecialPink)
    static let sdgWhite_40 = SwiftUI.Color(SDG.Color.sdgWhite_40)
    static let sdgWhite_80 = SwiftUI.Color(SDG.Color.sdgWhite_80)
    static let sdgYellowGreen = SwiftUI.Color(SDG.Color.sdgYellowGreen)
}

public extension UIColor {
    /// 내부 전용 생성자
    internal convenience init(sdg resource: SDG.Color) {
        self.init(named: resource.name, in: resource.bundle, compatibleWith: nil)!
    }

    /// 사용법: UIColor.neutral100
    static let primary200 = UIColor(sdg: SDG.Color.primary200)
    static let primary300_10 = UIColor(sdg: SDG.Color.primary300_10)
    static let primary300 = UIColor(sdg: SDG.Color.primary300)
    static let primary400 = UIColor(sdg: SDG.Color.primary400)
    static let primary50 = UIColor(sdg: SDG.Color.primary50)
    static let secondary200 = UIColor(sdg: SDG.Color.secondary200)
    static let secondary300_10 = UIColor(sdg: SDG.Color.secondary300_10)
    static let secondary300 = UIColor(sdg: SDG.Color.secondary300)
    static let secondary400_10 = UIColor(sdg: SDG.Color.secondary400_10)
    static let secondary400 = UIColor(sdg: SDG.Color.secondary400)
    static let secondary50 = UIColor(sdg: SDG.Color.secondary50)
    static let info = UIColor(sdg: SDG.Color.info)
    static let neutral0_10 = UIColor(sdg: SDG.Color.neutral0_10)
    static let neutral0 = UIColor(sdg: SDG.Color.neutral0)
    static let neutral100_10 = UIColor(sdg: SDG.Color.neutral100_10)
    static let neutral100 = UIColor(sdg: SDG.Color.neutral100)
    static let neutral150_10 = UIColor(sdg: SDG.Color.neutral150_10)
    static let neutral150 = UIColor(sdg: SDG.Color.neutral150)
    static let neutral200_10 = UIColor(sdg: SDG.Color.neutral200_10)
    static let neutral200 = UIColor(sdg: SDG.Color.neutral200)
    static let neutral250_10 = UIColor(sdg: SDG.Color.neutral250_10)
    static let neutral250 = UIColor(sdg: SDG.Color.neutral250)
    static let neutral300_10 = UIColor(sdg: SDG.Color.neutral300_10)
    static let neutral300 = UIColor(sdg: SDG.Color.neutral300)
    static let neutral350_10 = UIColor(sdg: SDG.Color.neutral350_10)
    static let neutral350 = UIColor(sdg: SDG.Color.neutral350)
    static let neutral400_10 = UIColor(sdg: SDG.Color.neutral400_10)
    static let neutral400 = UIColor(sdg: SDG.Color.neutral400)
    static let neutral50_10 = UIColor(sdg: SDG.Color.neutral50_10)
    static let neutral50 = UIColor(sdg: SDG.Color.neutral50)
    static let neutral500_10 = UIColor(sdg: SDG.Color.neutral500_10)
    static let neutral500 = UIColor(sdg: SDG.Color.neutral500)
    static let neutral600_10 = UIColor(sdg: SDG.Color.neutral600_10)
    static let neutral600 = UIColor(sdg: SDG.Color.neutral600)
    static let neutral700_10 = UIColor(sdg: SDG.Color.neutral700_10)
    static let neutral700 = UIColor(sdg: SDG.Color.neutral700)
    static let neutral900_10 = UIColor(sdg: SDG.Color.neutral900_10)
    static let neutral900 = UIColor(sdg: SDG.Color.neutral900)
    static let red300_10 = UIColor(sdg: SDG.Color.red300_10)
    static let red300 = UIColor(sdg: SDG.Color.red300)
    static let red350 = UIColor(sdg: SDG.Color.red350)
    static let red400 = UIColor(sdg: SDG.Color.red400)
    static let red50 = UIColor(sdg: SDG.Color.red50)
    static let sdgGreen_10 = UIColor(sdg: SDG.Color.sdgGreen_10)
    static let sdgGreen = UIColor(sdg: SDG.Color.sdgGreen)
    static let sdgPurple_10 = UIColor(sdg: SDG.Color.sdgPurple_10)
    static let sdgPurple = UIColor(sdg: SDG.Color.sdgPurple)
    static let sdgYellow_10 = UIColor(sdg: SDG.Color.sdgYellow_10)
    static let sdgYellow = UIColor(sdg: SDG.Color.sdgYellow)
    static let sdgBlack_40 = UIColor(sdg: SDG.Color.sdgBlack_40)
    static let sdgBlack_70 = UIColor(sdg: SDG.Color.sdgBlack_70)
    static let sdgCoolGray = UIColor(sdg: SDG.Color.sdgCoolGray)
    static let sdgLemon = UIColor(sdg: SDG.Color.sdgLemon)
    static let sdgOrange = UIColor(sdg: SDG.Color.sdgOrange)
    static let sdgRedPurple = UIColor(sdg: SDG.Color.sdgRedPurple)
    static let sdgSpecialPink = UIColor(sdg: SDG.Color.sdgSpecialPink)
    static let sdgWhite_40 = UIColor(sdg: SDG.Color.sdgWhite_40)
    static let sdgWhite_80 = UIColor(sdg: SDG.Color.sdgWhite_80)
    static let sdgYellowGreen = UIColor(sdg: SDG.Color.sdgYellowGreen)
}

// MARK: - ShapeStyle Extensions

public extension ShapeStyle where Self == SwiftUI.Color {
    /// 사용법: .background(.neutral100)
    static var primary200: SwiftUI.Color { SwiftUI.Color(SDG.Color.primary200) }
    static var primary300_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.primary300_10) }
    static var primary300: SwiftUI.Color { SwiftUI.Color(SDG.Color.primary300) }
    static var primary400: SwiftUI.Color { SwiftUI.Color(SDG.Color.primary400) }
    static var primary50: SwiftUI.Color { SwiftUI.Color(SDG.Color.primary50) }
    static var secondary200: SwiftUI.Color { SwiftUI.Color(SDG.Color.secondary200) }
    static var secondary300_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.secondary300_10) }
    static var secondary300: SwiftUI.Color { SwiftUI.Color(SDG.Color.secondary300) }
    static var secondary400_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.secondary400_10) }
    static var secondary400: SwiftUI.Color { SwiftUI.Color(SDG.Color.secondary400) }
    static var secondary50: SwiftUI.Color { SwiftUI.Color(SDG.Color.secondary50) }
    static var info: SwiftUI.Color { SwiftUI.Color(SDG.Color.info) }
    static var neutral0_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral0_10) }
    static var neutral0: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral0) }
    static var neutral100_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral100_10) }
    static var neutral100: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral100) }
    static var neutral150_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral150_10) }
    static var neutral150: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral150) }
    static var neutral200_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral200_10) }
    static var neutral200: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral200) }
    static var neutral250_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral250_10) }
    static var neutral250: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral250) }
    static var neutral300_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral300_10) }
    static var neutral300: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral300) }
    static var neutral350_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral350_10) }
    static var neutral350: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral350) }
    static var neutral400_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral400_10) }
    static var neutral400: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral400) }
    static var neutral50_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral50_10) }
    static var neutral50: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral50) }
    static var neutral500_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral500_10) }
    static var neutral500: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral500) }
    static var neutral600_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral600_10) }
    static var neutral600: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral600) }
    static var neutral700_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral700_10) }
    static var neutral700: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral700) }
    static var neutral900_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral900_10) }
    static var neutral900: SwiftUI.Color { SwiftUI.Color(SDG.Color.neutral900) }
    static var red300_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.red300_10) }
    static var red300: SwiftUI.Color { SwiftUI.Color(SDG.Color.red300) }
    static var red350: SwiftUI.Color { SwiftUI.Color(SDG.Color.red350) }
    static var red400: SwiftUI.Color { SwiftUI.Color(SDG.Color.red400) }
    static var red50: SwiftUI.Color { SwiftUI.Color(SDG.Color.red50) }
    static var sdgGreen_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgGreen_10) }
    static var sdgGreen: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgGreen) }
    static var sdgPurple_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgPurple_10) }
    static var sdgPurple: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgPurple) }
    static var sdgYellow_10: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgYellow_10) }
    static var sdgYellow: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgYellow) }
    static var sdgBlack_40: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgBlack_40) }
    static var sdgBlack_70: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgBlack_70) }
    static var sdgCoolGray: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgCoolGray) }
    static var sdgLemon: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgLemon) }
    static var sdgOrange: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgOrange) }
    static var sdgRedPurple: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgRedPurple) }
    static var sdgSpecialPink: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgSpecialPink) }
    static var sdgWhite_40: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgWhite_40) }
    static var sdgWhite_80: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgWhite_80) }
    static var sdgYellowGreen: SwiftUI.Color { SwiftUI.Color(SDG.Color.sdgYellowGreen) }
}

