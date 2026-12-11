---
name: sdg-ios-components
description: SDG iOS(ShoplDesignGuide) SwiftUI 컴포넌트로 화면을 구현하는 방법. SDGBoxButton·SDGSimpleInput·SDGCheckBox 같은 SDG 뷰를 만들 때, 버튼·입력·체크박스·탭·내비게이션·팝업·툴팁을 SDG로 구현할 때, 기획서나 디자인 시안 화면을 SDG 컴포넌트로 옮길 때, SDG 컴포넌트의 init 인자나 팝업 띄우는 법을 모를 때 사용한다.
---

# SDG iOS 컴포넌트 사용

## 작업 순서

SDG API는 추측하지 않고 MCP로 확인한다. SDG 컴포넌트는 Option 구조체와 Binding을 쓰는 고유 구조라서, 일반적인 SwiftUI 관례로 추측한 인자(`variant:`, `size: .large` 등)는 대부분 컴파일되지 않는다.

1. 요청이나 참고 자료에서 알 수 있는 정보로 `search_component`의 검색어를 정한다.
   - 사용자가 컴포넌트·템플릿을 지정했거나 기획서·Figma에 이름이 명시되어 있으면 그 이름으로 먼저 찾는다. 기존 코드를 수정할 때는 호출부의 Swift 타입이나 모디파이어 이름도 쓸 수 있다.
   - 이름 없이 원하는 동작만 주어지면 UI의 역할로 찾는다. “하단 버튼”, “체크박스”처럼 한국어로도 검색할 수 있다. 후보가 여럿이면 `get_design_guide`에서 용도를 비교한다.
2. `get_component_api`로 실제 init 또는 View 모디파이어의 시그니처를 확인하고 인자 라벨과 순서를 그대로 쓴다. 인자 구성이 복잡하면 `get_usage_example`의 호출부를 참고한다.
   - 검색이나 API 조회에서 찾지 못하면 앱이 사용하는 버전의 `ShoplDesignGuide` 소스와 앱의 기존 호출부를 확인한다. 팝업처럼 모디파이어로 제공되는 기능은 선언에서 확인한 `View.<모디파이어명>`으로도 API를 조회한다. MCP와 패키지 선언이 다르면 앱이 사용하는 버전의 선언을 따른다.
3. 크기·상태·스타일은 확인한 API의 `nestedTypes`, `relatedTypes`에 선언된 enum case를 쓴다.

**List Popup 예시** — 요청이나 Figma에 `List Popup`이라고 적혀 있으면 그 이름으로 검색한다. 검색에서 찾지 못하면 SDG 소스의 `Sources/ShoplDesignGuide/Template/Popup/ListPopup/SDGListPopup.swift`에서 `View.listPopup`과 `ListPopupModel`을 확인한다. `get_component_api("View.listPopup")`으로 인자를 확인하고 앱 저장소에서 `rg -n '\.listPopup\('`으로 기존 호출부를 찾는다.

## 공통 패턴

- **Option/Model 구조체**: 외형 설정은 `option: .init(...)`이나 `model: .init(...)`로 묶어 넘기는 컴포넌트가 많다. 어떤 구조체를 받는지는 init 시그니처로 확인한다.
- **Binding**: 선택·로딩·입력 텍스트 같은 상태는 `Binding`으로 넘긴다(`isSelected: $isSelected`). 고정값이면 `.constant(false)`.
- **이벤트**: 탭 등은 클로저 인자(`action:`, `onSelect:` 등)로 받는다.
- **deprecated init**: `get_component_api`의 `deprecated` 메시지가 가리키는 init을 쓴다.
- **version**: 컴포넌트의 디자인 스펙 버전이다(`SDGBoxButton.version`). 시안의 스펙 버전과 다르면 사용자에게 알린다.

## 팝업은 모디파이어로 띄운다

`SDGConfirmPopup` 같은 팝업 뷰는 public init이 없다. `get_component_api` 응답의 `note`와 `presentedBy`에 나오는 View 모디파이어를 쓴다.

```swift
// 인자는 get_component_api("centerConfirmPopup")로 다시 확인한다.
content
  .centerConfirmPopup(
    isPresented: showPopup,
    title: "타이틀",
    bodyText: "내용",
    leftButtonOption: .init(title: "취소", action: { showPopup = false }),
    rightButtonOption: .init(title: "확인", action: { confirm() })
  )
```

## 토큰과 아이콘

색·텍스트·간격·라운드·아이콘은 **sdg-ios-foundation** 스킬 규칙을 따른다.

## SDG에 없을 때

- 패키지 소스와 사용례를 확인한 결과 요청한 컴포넌트가 해당 iOS 버전에 미구현이면 사용자에게 알린다.
- 화면 전용 뷰가 필요하면 앱 저장소의 디자인 시스템 규칙을 따르고, SwiftUI로 작성할 때도 SDG 토큰을 사용한다.
