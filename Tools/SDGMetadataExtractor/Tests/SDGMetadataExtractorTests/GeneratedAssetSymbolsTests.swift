import XCTest
@testable import SDGMetadataExtractor

final class GeneratedAssetSymbolsTests: XCTestCase {
  func testDuplicateImageAccessorReportsBothAssetNames() throws {
    let fixture = try FixtureRepository(files: [
      "Sources/ShoplDesignGuide/Generated/TuistAssets+ShoplDesignGuide.swift": """
        public extension SDG.Image {
          static let ic31 = SDG.Image(name: "ic_31", bundle: dsBundle)
          static let ic31 = SDG.Image(name: "ic_3_1", bundle: dsBundle)
        }
        """
    ], testCase: self)

    XCTAssertThrowsError(try GeneratedAssetSymbols.load(from: fixture.repository)) { error in
      let message = String(describing: error)
      XCTAssertTrue(message.contains("ic_31"), message)
      XCTAssertTrue(message.contains("ic_3_1"), message)
    }
  }
}
