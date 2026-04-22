import Combine
import Foundation

@MainActor
final class SidebarViewModelImpl: ObservableObject {
    @Published private(set) var conversations: [ConversationSummary] = []

    private let chatStore: ChatStore
    private var cancellables: Set<AnyCancellable> = []

    init(chatStore: ChatStore = ChatStore()) {
        self.chatStore = chatStore
        chatStore.$conversations
            .receive(on: DispatchQueue.main)
            .assign(to: &self.$conversations)
    }
}
