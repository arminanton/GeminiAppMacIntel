import XCTest
@testable import GeminiIntelLauncher

final class LauncherNotificationTests: XCTestCase {
    func testNotificationNamesAreUnique() {
        XCTAssertEqual(Set(LauncherNotification.allCases.map(\.rawValue)).count, LauncherNotification.allCases.count)
    }

    func testKnownNotificationNamesRemainStable() {
        XCTAssertEqual(LauncherNotification.openApp.rawValue, ".launcher.openApp")
        XCTAssertEqual(LauncherNotification.openMinichat.rawValue, ".launcher.openMinichat")
        XCTAssertEqual(LauncherNotification.openAppWithScreenshot.rawValue, ".launcher.openAppWithScreenshot")
    }

    func testNotificationKeysRemainStable() {
        XCTAssertEqual(LauncherNotificationKey.triggerKey, "triggerKey")
        XCTAssertEqual(LauncherNotificationKey.route, "route")
        XCTAssertEqual(LauncherNotificationKey.timestamp, "timestamp")
    }
}
