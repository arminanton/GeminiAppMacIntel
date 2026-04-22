
import Combine
import Foundation

@MainActor
final class MinichatViewModel: ObservableObject {
    let chatViewModel: ChatViewModel

    init(chatService: RobinChatServiceImpl, chatStore: ChatStore) {
        let appState = AppState()
        self.chatViewModel = ChatViewModel(
            appState: appState,
            chatStore: chatStore,
            chatService: chatService
        )
        appState.currentRoute = .home
    }
}
