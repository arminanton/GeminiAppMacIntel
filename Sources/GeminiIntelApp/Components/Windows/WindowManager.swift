import AppKit

@MainActor
final class WindowManager: NSObject {
    private let appState: AppState
    private let chatStore: ChatStore
    private let chatService: RobinChatServiceImpl
    private let screenShareService = ChatScreenShareServiceImpl()

    private var omnichatWindow: OmnichatWindow?
    private var minichatWindow: MinichatWindow?

    init(appState: AppState, chatStore: ChatStore, chatService: RobinChatServiceImpl) {
        self.appState = appState
        self.chatStore = chatStore
        self.chatService = chatService
    }

    func prepare() {
        _ = fullWindow
        _ = miniWindow
    }

    func openApp(
        route: AppRoute = .home,
        prefillText: String? = nil,
        captureScreenshot: Bool = false
    ) {
        appState.currentRoute = route
        appState.pendingPrefillText = prefillText

        if captureScreenshot, let screenshotPath = screenShareService.captureScreenshotAttachment() {
            appState.pendingPrefillAttachments = [screenshotPath]
        } else {
            appState.pendingPrefillAttachments = []
        }

        fullWindow.show(route: route, prefillText: prefillText, screenshotRequested: captureScreenshot)
        miniWindow.window?.orderOut(nil)
    }

    func openMinichat(prefillText: String? = nil) {
        miniWindow.show(prefillText: prefillText)
    }

    func toggleActiveWindowMode() {
        if fullWindow.window?.isVisible == true {
            fullWindow.window?.orderOut(nil)
            miniWindow.show(prefillText: appState.pendingPrefillText)
        } else {
            openApp(route: appState.currentRoute, prefillText: appState.pendingPrefillText)
        }
    }

    private var fullWindow: OmnichatWindow {
        if let omnichatWindow {
            return omnichatWindow
        }
        let created = OmnichatWindow(
            appState: appState,
            chatStore: chatStore,
            chatService: chatService
        )
        omnichatWindow = created
        return created
    }

    private var miniWindow: MinichatWindow {
        if let minichatWindow {
            return minichatWindow
        }
        let created = MinichatWindow(chatService: chatService, chatStore: chatStore)
        minichatWindow = created
        return created
    }
}
