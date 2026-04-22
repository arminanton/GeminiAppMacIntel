import XCTest
@testable import GeminiIntel

@MainActor
final class BrowserContextPersistenceIntegrationTests: XCTestCase {
    func testRecordPersistsAndReloadsFromDisk() throws {
        let tempRoot = FileManager.default.temporaryDirectory.appending(path: UUID().uuidString, directoryHint: .isDirectory)
        try FileManager.default.createDirectory(at: tempRoot, withIntermediateDirectories: true)

        let storageURL = tempRoot.appending(path: "snapshots.json")
        let store = BrowserContextStore(storageURL: storageURL)

        let snapshot = store.record(
            title: "Example",
            url: "https://example.com",
            selectedText: "selected text",
            htmlDump: "<html><body>hello</body></html>"
        )

        XCTAssertEqual(store.snapshots.count, 1)
        XCTAssertTrue(FileManager.default.fileExists(atPath: storageURL.path()))
        XCTAssertNotNil(snapshot.htmlDumpPath)

        let reloaded = BrowserContextStore(storageURL: storageURL)
        XCTAssertEqual(reloaded.snapshots.count, 1)
        XCTAssertEqual(reloaded.snapshots.first?.title, "Example")
        XCTAssertEqual(reloaded.snapshots.first?.selectedText, "selected text")

        if let dumpPath = reloaded.snapshots.first?.htmlDumpPath {
            XCTAssertTrue(FileManager.default.fileExists(atPath: dumpPath))
        } else {
            XCTFail("Expected htmlDumpPath to be persisted")
        }
    }
}
