import XCTest
@testable import GeminiIntel

final class AppRouteTests: XCTestCase {
    func testObservedRoutesAreUnique() {
        XCTAssertEqual(Set(AppRoute.observed.map(\.path)).count, AppRoute.observed.count)
    }

    func testRelativeRouteBuildsGeminiURL() {
        let route = AppRoute(path: "/extensions")
        XCTAssertEqual(route.url.absoluteString, "https://gemini.google.com/extensions")
    }

    func testAbsoluteURLIsPreserved() {
        let route = AppRoute(path: "https://example.com/test")
        XCTAssertEqual(route.url.absoluteString, "https://example.com/test")
    }

    func testKnownLabelsAreStable() {
        XCTAssertEqual(AppRoute.home.label, "Home")
        XCTAssertEqual(AppRoute.extensions.label, "Extensions")
        XCTAssertEqual(AppRoute.personalizationSettings.label, "Personalization")
    }
}
