# SDG Builder 저장소 작업 지침

SDG 컴포넌트와 샘플 화면을 수정할 때는 [$sdg-builder-rule](.agents/skills/sdg-builder-rule/SKILL.md)이 안내하는 `sdg-ios` 플러그인의 공통 제작 규칙을 읽고 적용한다. 저장소 지침은 허용된 소스 경로를 확대하지 않는다. 공개 API 호환성, 기존 사용자 변경, 리소스 담당자의 작업 경계를 유지한다.

새로 만들거나 수정하는 모든 SDG 컴포넌트·템플릿에는 Skill에서 정한 문서 주석을 추가·갱신하고, 컴포넌트 디자인 버전을 명시한다. 정확한 버전은 디자인 요구사항에서 확인하고, 임의로 만들거나 자동 증가시키지 않는다. 컴포넌트는 `Sources/ShoplDesignGuide/Component`, 복합 UI는 기존 `Template`의 가까운 구현과 2칸 들여쓰기를 따른다.

## SampleApp

- 샘플은 `SampleApp/Sources`의 가까운 구현을 따른다. 입력과 콜백을 시연할 때는 기존 `@State`·`ObservableObject` 패턴에 맞춰 필요한 상태만 둔다. 샘플 안에서 일어난 상태 변경과 실제 API 요청을 구분해 설명한다.
- 확인된 Figma `componentProperties`, 컴포넌트의 공개 입력, 샘플 제어 항목을 대조해 선택지와 의미가 일치하는지 확인한다. 예시 데이터와 콜백은 디자인 설정과 구분한다.
- 샘플을 연결할 때 `SDGCatalog`와 `SDGViewConfig`의 기존 등록을 확인하고 대상 항목만 수정한다. 카탈로그에서 해당 상세 화면으로 연결되는지 확인한다.
- `SDGGuideDetailView`에 표시하는 디자인 버전은 컴포넌트의 `version` 프로퍼티를 직접 참조한다. 샘플 View나 상태 모델에 버전 문자열을 중복 선언하지 않는다. [버전 표시 구현 예시](https://github.com/shopl/shopl-design-guide-ios/blob/070c800874a339f3c93afbd45e8a23b63f4eadb8/SampleApp/Sources/DemoViews/Guide/SDGGuideDetailView.swift)

## MCP 생성 데이터

`Sources/`, `SampleApp/Sources/`, `Package.swift`가 바뀌면(main 머지로 들어온 변경 포함) `cd mcp && npm run build`를 실행하고 바뀐 `plugins/sdg-ios/server/`를 같은 PR에 커밋한다. `*.generated.json`과 `server/index.mjs`는 손으로 고치지 않는다. 툴체인이 없어 실행할 수 없으면 생성 데이터를 갱신하지 않았다고 보고한다. 절차와 CI 검사: [mcp/README.md](mcp/README.md#sdg-코드를-바꿨을-때)
