import XCTest
@testable import GeminiIntel

@MainActor
final class ChatWorkflowIntegrationTests: XCTestCase {
    func testChatWorkflowCreatesConversationAndResponse() async throws {
        let appState = AppState()
        let chatStore = ChatStore()
        let chatService = RobinChatServiceImpl(chatStore: chatStore)
        let viewModel = ChatViewModel(appState: appState, chatStore: chatStore, chatService: chatService)

        XCTAssertEqual(chatStore.conversations.count, 1)

        viewModel.inputText = "Integration workflow prompt"
        viewModel.send()

        try await Task.sleep(nanoseconds: 250_000_000)

        XCTAssertEqual(chatStore.messages.count, 3)
        XCTAssertTrue(chatStore.messages.last?.text.contains("Stub response") == true)
        XCTAssertTrue(chatStore.conversations.contains(where: { $0.title.contains("Integration workflow prompt".prefix(32)) }))
    }
}
