
import Foundation

@MainActor
final class ConversationLoader {
    func loadSeedConversations() -> [ConversationSummary] {
        [
            ConversationSummary(id: UUID().uuidString, title: "Welcome"),
            ConversationSummary(id: UUID().uuidString, title: "Temporary Chat"),
        ]
    }
}
