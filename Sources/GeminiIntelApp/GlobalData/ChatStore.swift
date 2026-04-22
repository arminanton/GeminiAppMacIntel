
import Combine
import Foundation

@MainActor
final class ChatStore: ObservableObject {
    @Published private(set) var messages: [ConversationMessage]
    @Published private(set) var conversations: [ConversationSummary]

    init() {
        messages = [
            ConversationMessage(
                role: .assistant,
                text: "GeminiIntel clean-room scaffold is ready. Type a prompt to exercise the replacement shell."
            )
        ]
        conversations = [
            ConversationSummary(id: UUID().uuidString, title: "Welcome"),
        ]
    }

    func appendUserMessage(_ text: String, attachments: [String] = []) {
        messages.append(ConversationMessage(role: .user, text: text, attachments: attachments))
    }

    func appendAssistantMessage(_ text: String) {
        messages.append(ConversationMessage(role: .assistant, text: text))
    }

    func loadConversation(_ conversation: ConversationSummary) {
        conversations.removeAll { $0.id == conversation.id }
        conversations.insert(conversation, at: 0)
    }

    func ensureConversation(for id: String, title: String) {
        guard !conversations.contains(where: { $0.id == id }) else { return }
        conversations.insert(ConversationSummary(id: id, title: title), at: 0)
    }
}
