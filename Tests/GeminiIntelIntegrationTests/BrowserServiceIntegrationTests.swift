import XCTest
@testable import GeminiIntel

@MainActor
final class BrowserServiceIntegrationTests: XCTestCase {
    func testInstallNativeMessagingManifestWritesExpectedJSON() throws {
        let tempRoot = FileManager.default.temporaryDirectory.appending(path: UUID().uuidString, directoryHint: .isDirectory)
        try FileManager.default.createDirectory(at: tempRoot, withIntermediateDirectories: true)

        let contextStore = BrowserContextStore(storageURL: tempRoot.appending(path: "snapshots.json"))
        let service = BrowserServiceImpl(contextStore: contextStore)

        let outputURL = try service.installNativeMessagingManifest(
            binaryPath: "/Applications/GeminiIntel.app/Contents/MacOS/GeminiIntel",
            hostDirectory: tempRoot
        )

        XCTAssertTrue(FileManager.default.fileExists(atPath: outputURL.path()))

        let data = try Data(contentsOf: outputURL)
        let manifest = try JSONDecoder().decode(ChromeNativeMessagingManifest.self, from: data)

        XCTAssertEqual(manifest.name, "com.example.geminiintel.client")
        XCTAssertEqual(manifest.path, "/Applications/GeminiIntel.app/Contents/MacOS/GeminiIntel")
        XCTAssertEqual(manifest.allowedOrigins.count, ChromeNativeMessagingManifest.observedExtensionIDs.count)
    }
}
