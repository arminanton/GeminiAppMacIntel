import XCTest
@testable import GeminiIntel

final class ManifestAndRPCSurfaceTests: XCTestCase {
    func testObservedManifestTemplateBuildsAllowedOrigins() throws {
        let manifest = ChromeNativeMessagingManifest.observedTemplate(binaryPath: "/Applications/GeminiIntel.app/Contents/MacOS/GeminiIntel")
        XCTAssertEqual(manifest.name, "com.example.geminiintel.client")
        XCTAssertEqual(manifest.type, "stdio")
        XCTAssertEqual(manifest.path, "/Applications/GeminiIntel.app/Contents/MacOS/GeminiIntel")
        XCTAssertEqual(manifest.allowedOrigins.count, ChromeNativeMessagingManifest.observedExtensionIDs.count)
        XCTAssertTrue(manifest.allowedOrigins.allSatisfy { $0.hasPrefix("chrome-extension://") })
    }

    func testRPCMethodsRemainUniqueAndContainCoreCalls() {
        XCTAssertEqual(Set(RobinRPCMethod.allCases.map(\.rawValue)).count, RobinRPCMethod.allCases.count)
        XCTAssertTrue(RobinRPCMethod.allCases.contains(.processQuery))
        XCTAssertTrue(RobinRPCMethod.allCases.contains(.listConversations))
        XCTAssertTrue(RobinRPCMethod.allCases.contains(.updateUserPreferences))
    }

    func testManifestConstantsRemainDocumented() {
        XCTAssertEqual(ManifestConstants.observedBundleVersion, "1.49.2.233")
        XCTAssertEqual(ManifestConstants.observedUpdateChannel, "m1-prod")
        XCTAssertEqual(ManifestConstants.observedMinimumSystemVersion, "15.0")
    }
}
