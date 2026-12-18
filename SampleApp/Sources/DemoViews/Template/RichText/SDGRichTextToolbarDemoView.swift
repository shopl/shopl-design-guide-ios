import ShoplDesignGuide
import SwiftUI

/// Rich Text Toolbar의 동작을 확인하기 위한 임시 샘플 화면입니다.
struct SDGRichTextToolbarDemoView: View {
  @State private var editing = false
  @State private var background = SDGRichTextToolbar.BackgroundColor.lightGray
  @State private var divider = true
  @State private var linkDivider = true
  @State private var lists = true
  // 미리보기에서는 Input을 연결하지 않아 문서 편집 버튼이 비활성 상태로 유지됩니다.
  @StateObject private var previewEditor = SDGRichTextEditorModel()
  @StateObject private var editor = SDGRichTextEditorModel(initialHTML: "<p>텍스트를 선택해 서식을 적용하세요.</p>")

  private var toolbarModel: SDGRichTextToolbar.Model {
    let actions = Set(SDGRichTextToolbar.Action.allCases)
    return .init(
      backgroundColor: background, showTopDivider: divider, showLinkInputTopDivider: linkDivider,
      actions: lists ? actions : actions.subtracting([.bulletList, .numberList])
    )
  }

  var body: some View {
    VStack(spacing: 16) {
      if !editing { SDGRichTextToolbar(editor: previewEditor, model: toolbarModel) }
      Picker("Background Color", selection: $background) {
        Text("Light Gray").tag(SDGRichTextToolbar.BackgroundColor.lightGray)
        Text("White").tag(SDGRichTextToolbar.BackgroundColor.white)
        Text("Transparent").tag(SDGRichTextToolbar.BackgroundColor.transparent)
      }
      .pickerStyle(.segmented)
      Toggle("Show Top Divider", isOn: $divider)
      Toggle("Link Input · Show Top Divider", isOn: $linkDivider)
      Toggle("목록 버튼", isOn: $lists)
      Button("키보드 위에서 편집") { editing = true }
    }
    .padding()
    .fullScreenCover(isPresented: $editing) {
      ScrollView {
        VStack {
          HStack {
            Spacer()
            Button("닫기") {
              editor.endEditing()
              editing = false
            }
          }
          SDGRichTextInput(editor: editor, model: .init(maxCount: 500))
          Toggle("Show Link Input", isOn: Binding(
            get: { editor.showLinkInput }, set: { editor.setShowLinkInput($0) }
          ))
        }
        .padding()
      }
      .sdgRichTextToolbar(editor: editor, model: toolbarModel)
    }
  }
}

#Preview { SDGRichTextToolbarDemoView() }
