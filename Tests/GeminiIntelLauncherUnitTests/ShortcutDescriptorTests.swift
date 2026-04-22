import AppKit
import XCTest
@testable import GeminiIntelLauncher

final class ShortcutDescriptorTests: XCTestCase {
    func testDisplayStringIncludesModifiersAndSpaceLabel() {
        let descriptor = ShortcutDescriptor(
            id: "test",
            keyCode: 49,
            modifierFlags: [.command, .shift],
            name: "Test"
        )

        XCTAssertTrue(descriptor.displayString.contains("⌘"))
        XCTAssertTrue(descriptor.displayString.contains("⇧"))
        XCTAssertTrue(descriptor.displayString.contains("Space"))
    }

    func testCarbonModifiersAreMapped() {
        let descriptor = ShortcutDescriptor(
            id: "test",
            keyCode: 49,
            modifierFlags: [.command, .option, .control, .shift],
            name: "Test"
        )

        XCTAssertNotEqual(descriptor.carbonModifiers, 0)
    }
}
