
import Foundation

@MainActor
final class NotebookLMServiceImpl {
    func notebooks() -> [ConversationSummary] {
        [
            ConversationSummary(id: UUID().uuidString, title: "Implementation map"),
            ConversationSummary(id: UUID().uuidString, title: "Update deltas"),
        ]
    }
}
