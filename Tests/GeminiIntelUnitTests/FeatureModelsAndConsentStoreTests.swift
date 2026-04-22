import XCTest
@testable import GeminiIntel

final class FeatureModelsAndConsentStoreTests: XCTestCase {
    func testModelPresetSubtitlesAreNonEmpty() {
        XCTAssertTrue(AppModelPreset.allCases.allSatisfy { !$0.subtitle.isEmpty })
    }

    func testToolConsentKindsHaveTitlesAndDetails() {
        XCTAssertTrue(ToolConsentKind.allCases.allSatisfy { !$0.title.isEmpty && !$0.detail.isEmpty })
    }
}

@MainActor
final class ToolConsentStoreTests: XCTestCase {
    private var suiteName: String!
    private var defaults: UserDefaults!

    override func setUp() {
        super.setUp()
        suiteName = "GeminiIntel.ToolConsentStoreTests.\(UUID().uuidString)"
        defaults = UserDefaults(suiteName: suiteName)!
        defaults.removePersistentDomain(forName: suiteName)
    }

    override func tearDown() {
        defaults.removePersistentDomain(forName: suiteName)
        defaults = nil
        suiteName = nil
        super.tearDown()
    }

    func testInitialStoreContainsAllConsentKinds() {
        let store = ToolConsentStore(defaults: defaults)
        XCTAssertEqual(store.records.count, ToolConsentKind.allCases.count)
        XCTAssertEqual(Set(store.records.map(\.kind)), Set(ToolConsentKind.allCases))
    }

    func testGrantPersistsAcrossReinitialization() {
        let store = ToolConsentStore(defaults: defaults)
        store.set(true, for: .screenShare, note: "manual approval")

        let reloaded = ToolConsentStore(defaults: defaults)
        let record = reloaded.record(for: .screenShare)

        XCTAssertTrue(record.isGranted)
        XCTAssertEqual(record.note, "manual approval")
        XCTAssertTrue(reloaded.grantedKinds().contains(.screenShare))
    }

    func testToggleChangesState() {
        let store = ToolConsentStore(defaults: defaults)
        XCTAssertFalse(store.record(for: .browserContext).isGranted)
        store.toggle(.browserContext)
        XCTAssertTrue(store.record(for: .browserContext).isGranted)
    }
}
