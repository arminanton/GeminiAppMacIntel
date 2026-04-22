import Foundation

@MainActor
final class ChatInfoCacheImpl {
    private let storageURL = GeminiIntelPaths.applicationSupportDirectory().appending(path: "chat-info-cache.json")

    func load() -> [ConversationSummary] {
        guard let data = try? Data(contentsOf: storageURL),
              let decoded = try? JSONDecoder().decode([ConversationSummary].self, from: data) else {
            return []
        }
        return decoded
    }

    func save(_ conversations: [ConversationSummary]) {
        guard let data = try? JSONEncoder().encode(conversations) else { return }
        try? data.write(to: storageURL)
    }

    func upsert(id: String, title: String) {
        var conversations = load()
        if let index = conversations.firstIndex(where: { $0.id == id }) {
            conversations[index].title = title
            conversations[index].updatedAt = Date()
        } else {
            conversations.insert(ConversationSummary(id: id, title: title), at: 0)
        }
        save(conversations)
    }
}
