import AppKit
import SwiftUI

@MainActor
final class OmnichatWindow: NSWindowController {
    let viewModel: ChatViewModel

    init(appState: AppState, chatStore: ChatStore, chatService: RobinChatServiceImpl) {
        self.viewModel = ChatViewModel(
            appState: appState,
            chatStore: chatStore,
            chatService: chatService
        )

        let contentView = ChatContentView(viewModel: viewModel, compactMode: false)
        let hostingController = NSHostingController(rootView: contentView)

        let window = NSWindow(contentViewController: hostingController)
        window.title = "Gemini"
        window.identifier = NSUserInterfaceItemIdentifier("window.omnichat")
        window.setContentSize(NSSize(width: 980, height: 760))
        window.styleMask = [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView]
        window.titlebarAppearsTransparent = true
        window.toolbarStyle = .unifiedCompact
        window.isReleasedWhenClosed = false

        super.init(window: window)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func show(route: AppRoute, prefillText: String?, screenshotRequested: Bool) {
        viewModel.currentRoute = route
        if let prefillText, !prefillText.isEmpty {
            viewModel.inputText = prefillText
        }

        if screenshotRequested {
            viewModel.attachments.append("screenshot://pending")
        }

        showWindow(nil)
        window?.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
}
