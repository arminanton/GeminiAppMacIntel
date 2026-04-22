import Foundation

@MainActor
final class MacConvModeOrchestratorImpl {
    private let liveService = GeminiLiveServiceImpl()
    private let accessibilityService = AccessibilityServiceImpl()
    private let browserService = BrowserServiceImpl()

    func startConversationMode(shareScreen: Bool = false) -> String {
        liveService.startSession(shareScreen: shareScreen)
    }

    func stopConversationMode() {
        liveService.stopSession()
    }

    func contextSummary() -> String {
        let focused = accessibilityService.focusedElementDescription()
        let browser = browserService.recentContextSnapshots().first?.title ?? "No browser context"
        return "\(focused) • \(browser)"
    }
}
