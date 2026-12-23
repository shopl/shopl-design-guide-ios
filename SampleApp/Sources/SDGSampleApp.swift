import SwiftUI

@main
struct SDGSampleApp: App {
  init() {
    SDGViewConfig.configure()
  }

  var body: some Scene {
    WindowGroup {
      AppView()
    }
  }
}
