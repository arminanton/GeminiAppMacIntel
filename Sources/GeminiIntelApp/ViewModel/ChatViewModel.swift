
import Combine
import CoreGraphics
import Foundation

@MainActor
final class ChatViewModel: ObservableObject {
    @Published var inputText: String = ""
    @Published var messages: [ConversationMessage] = []
    @Published var conversations: [ConversationSummary] = []
    @Published var currentRoute: AppRoute = .home
    @Published var selectedModel: String = "Fast"
    @Published var isTemporaryChat: Bool = false
    @Published var webContentHeight: CGFloat = 420
    @Published var attachments: [String] = []
    @Published var isSending = false

    private let appState: AppState
    private let chatStore: ChatStore
    private let chatService: RobinChatServiceImpl
    private var cancellables: Set<AnyCancellable> = []

    init(appState: AppState, chatStore: ChatStore, chatService: RobinChatServiceImpl) {
        self.appState = appState
        self.chatStore = chatStore
        self.chatService = chatService
        self.currentRoute = appState.currentRoute
        self.selectedModel = appState.selectedModel
        self.isTemporaryChat = appState.isTemporaryChatEnabled
        bind()
    }

    func send() {
        let text = inputText.trimmed
        guard !text.isEmpty else { return }

        isSending = true
        let pendingAttachments = attachments
        chatStore.appendUserMessage(text, attachments: pendingAttachments)
        inputText = ""
        attachments = []

        Task { @MainActor in
            defer { isSending = false }
            let request = ProcessQueryRequest(
                query: text,
                attachments: pendingAttachments,
                temporaryChat: isTemporaryChat
            )

            do {
                let response = try await chatService.processQuery(request)
                chatStore.ensureConversation(for: response.conversationID, title: text.prefix(32).description)
                chatStore.appendAssistantMessage(response.outputText)
            } catch {
                chatStore.appendAssistantMessage("ProcessQuery failed in the scaffold: \(error.localizedDescription)")
            }
        }
    }

    func loadConversation(_ conversation: ConversationSummary) {
        chatStore.loadConversation(conversation)
    }

    private func bind() {
        chatStore.$messages
            .receive(on: DispatchQueue.main)
            .assign(to: &$messages)

        chatStore.$conversations
            .receive(on: DispatchQueue.main)
            .assign(to: &$conversations)

        appState.$currentRoute
            .receive(on: DispatchQueue.main)
            .assign(to: &$currentRoute)

        appState.$selectedModel
            .receive(on: DispatchQueue.main)
            .assign(to: &$selectedModel)

        appState.$isTemporaryChatEnabled
            .receive(on: DispatchQueue.main)
            .assign(to: &$isTemporaryChat)

        appState.$pendingPrefillText
            .compactMap { $0 }
            .receive(on: DispatchQueue.main)
            .sink { [weak self] text in
                self?.inputText = text
            }
            .store(in: &cancellables)

        appState.$pendingPrefillAttachments
            .receive(on: DispatchQueue.main)
            .assign(to: &$attachments)

        $currentRoute
            .dropFirst()
            .sink { [weak self] value in
                self?.appState.currentRoute = value
            }
            .store(in: &cancellables)

        $selectedModel
            .dropFirst()
            .sink { [weak self] value in
                self?.appState.selectedModel = value
            }
            .store(in: &cancellables)

        $isTemporaryChat
            .dropFirst()
            .sink { [weak self] value in
                self?.appState.isTemporaryChatEnabled = value
            }
            .store(in: &cancellables)
    }
}
