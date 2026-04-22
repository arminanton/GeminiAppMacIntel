import AppKit
import SwiftUI

@MainActor
public final class MinichatWindow: NSWindowController {
    public let viewModel: MinichatViewModel

    public init(chatService: RobinChatServiceImpl, chatStore: ChatStore) {
        self.viewModel = MinichatViewModel(chatService: chatService, chatStore: chatStore)

        let contentView = ChatContentView(
            viewModel: viewModel.chatViewModel,
            compactMode: true
        )

        let hostingController = NSHostingController(rootView: contentView)

        let window = NSWindow(contentViewController: hostingController)
        window.title = "Gemini Mini"
        window.identifier = NSUserInterfaceItemIdentifier("window.minichat")
        window.setContentSize(NSSize(width: 420, height: 560))
        window.styleMask = [.titled, .closable, .miniaturizable, .fullSizeContentView]
        window.titlebarAppearsTransparent = true
        window.isReleasedWhenClosed = false
        window.level = .floating

        super.init(window: window)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    public func show(prefillText: String? = nil) {
        if let prefillText, !prefillText.isEmpty {
            viewModel.chatViewModel.inputText = prefillText
        }
        showWindow(nil)
        window?.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
}
