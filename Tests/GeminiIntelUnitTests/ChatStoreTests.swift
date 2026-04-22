import XCTest
@testable import GeminiIntel

@MainActor
final class ChatStoreTests: XCTestCase {
    func testAppendUserAndAssistantMessages() {
        let store = ChatStore()
        let initialCount = store.messages.count

        store.appendUserMessage("hello", attachments: ["file://test.png"])
        store.appendAssistantMessage("world")

        XCTAssertEqual(store.messages.count, initialCount + 2)
        XCTAssertEqual(store.messages[initialCount].role, .user)
        XCTAssertEqual(store.messages[initialCount].attachments, ["file://test.png"])
        XCTAssertEqual(store.messages[initialCount + 1].role, .assistant)
    }

    func testEnsureConversationAddsOnlyOnce() {
        let store = ChatStore()
        store.ensureConversation(for: "abc", title: "Alpha")
        store.ensureConversation(for: "abc", title: "Alpha")

        let matching = store.conversations.filter { $0.id == "abc" }
        XCTAssertEqual(matching.count, 1)
    }

    func testLoadConversationMovesItToFront() {
        let store = ChatStore()
        let conversation = ConversationSummary(id: "move-me", title: "Move Me")
        store.ensureConversation(for: conversation.id, title: conversation.title)

        store.loadConversation(conversation)

        XCTAssertEqual(store.conversations.first?.id, conversation.id)
    }
}
