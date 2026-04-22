import XCTest

final class GeminiIntelUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    private func makeApp(arguments: [String]) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = ["--ui-testing", "--skip-startup-tasks"] + arguments
        return app
    }

    func testMainWindowLaunchesAndSendFlowWorks() {
        let app = makeApp(arguments: ["--uitest-open-app", "--prefill-text", "UI smoke prompt"])
        app.launch()

        XCTAssertTrue(app.windows["Gemini"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["label.header.omnichat"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["button.send"].waitForExistence(timeout: 5))

        let sendButton = app.buttons["button.send"]
        XCTAssertTrue(sendButton.isEnabled)
        sendButton.click()

        let assistantResponse = app.staticTexts.containing(NSPredicate(format: "label CONTAINS %@", "Stub response")).element
        XCTAssertTrue(assistantResponse.waitForExistence(timeout: 5))
    }

    func testMiniChatLaunches() {
        let app = makeApp(arguments: ["--uitest-open-minichat", "--prefill-text", "Mini UI prompt"])
        app.launch()

        XCTAssertTrue(app.windows["Gemini Mini"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["label.header.minichat"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["button.send"].waitForExistence(timeout: 5))
    }
}
