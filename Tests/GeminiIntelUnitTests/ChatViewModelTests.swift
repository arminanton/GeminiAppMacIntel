import XCTest
@testable import GeminiIntel

@MainActor
final class ChatViewModelTests: XCTestCase {
    func testSendAddsUserAndAssistantMessagesAndClearsComposer() async throws {
        let appState = AppState()
        let chatStore = ChatStore()
        let chatService = RobinChatServiceImpl(chatStore: chatStore)
        let viewModel = ChatViewModel(appState: appState, chatStore: chatStore, chatService: chatService)

        viewModel.inputText = "Test prompt"
        viewModel.attachments = ["file://example.png"]
        viewModel.isTemporaryChat = true

        viewModel.send()
        try await Task.sleep(nanoseconds: 250_000_000)

        XCTAssertEqual(chatStore.messages.count, 3)
        XCTAssertEqual(chatStore.messages[1].role, .user)
        XCTAssertEqual(chatStore.messages[1].text, "Test prompt")
        XCTAssertEqual(chatStore.messages[1].attachments, ["file://example.png"])
        XCTAssertEqual(chatStore.messages[2].role, .assistant)
        XCTAssertTrue(chatStore.messages[2].text.contains("Stub response"))
        XCTAssertEqual(viewModel.inputText, "")
        XCTAssertTrue(viewModel.attachments.isEmpty)
        XCTAssertFalse(viewModel.isSending)
    }

    func testStateBindingsRoundTripSelectedModelAndRoute() async throws {
        let appState = AppState()
        let chatStore = ChatStore()
        let chatService = RobinChatServiceImpl(chatStore: chatStore)
        let viewModel = ChatViewModel(appState: appState, chatStore: chatStore, chatService: chatService)

        viewModel.selectedModel = "Thinking"
        viewModel.currentRoute = .extensions
        viewModel.isTemporaryChat = true

        try await Task.sleep(nanoseconds: 100_000_000)

        XCTAssertEqual(appState.selectedModel, "Thinking")
        XCTAssertEqual(appState.currentRoute, .extensions)
        XCTAssertTrue(appState.isTemporaryChatEnabled)
    }
}
