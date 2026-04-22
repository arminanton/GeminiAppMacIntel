
import Foundation

@MainActor
final class RobinChatServiceImpl {
    private let chatStore: ChatStore

    init(chatStore: ChatStore) {
        self.chatStore = chatStore
    }

    func acceptTermsOfService(_ request: AcceptTermsOfServiceRequest) async throws -> AcceptTermsOfServiceResponse {
        RobinOperationResponse(method: RobinRPCMethod.acceptTermsOfService.rawValue, note: "Accepted \(request.version)")
    }

    func checkGeminiQuota(_ request: CheckGeminiQuotaRequest = .init()) async throws -> CheckGeminiQuotaResponse {
        QuotaStatusResponse(remainingQueries: 999, resetDescription: "Local stub")
    }

    func createBot(_ request: CreateBotRequest) async throws -> CreateBotResponse {
        BotResponse(botID: UUID().uuidString, name: request.name, prompt: request.prompt)
    }

    func createNotebookSource(_ request: CreateNotebookSourceRequest) async throws -> CreateNotebookSourceResponse {
        NotebookSourceResponse(
            notebookID: request.notebookID,
            sourceID: UUID().uuidString,
            title: request.title,
            sourceURL: request.sourceURL
        )
    }

    func createSharedConversation(_ request: CreateSharedConversationRequest) async throws -> CreateSharedConversationResponse {
        SharedConversationResponse(
            conversationID: request.conversationID,
            shareURL: "https://gemini.google.com/share/\(request.conversationID)"
        )
    }

    func deleteBot(_ request: DeleteBotRequest) async throws -> DeleteBotResponse {
        RobinOperationResponse(method: RobinRPCMethod.deleteBot.rawValue, note: "Deleted \(request.botID)")
    }

    func deleteConversation(_ request: DeleteConversationRequest) async throws -> DeleteConversationResponse {
        RobinOperationResponse(method: RobinRPCMethod.deleteConversation.rawValue, note: "Deleted \(request.conversationID)")
    }

    func deleteNotebookSource(_ request: DeleteNotebookSourceRequest) async throws -> DeleteNotebookSourceResponse {
        RobinOperationResponse(method: RobinRPCMethod.deleteNotebookSource.rawValue, note: "Deleted \(request.sourceID)")
    }

    func downloadGeneratedImage(_ request: DownloadGeneratedImageRequest) async throws -> DownloadGeneratedImageResponse {
        DownloadGeneratedImageResponse(
            artifactID: request.artifactID,
            localPath: request.destinationPath ?? "/tmp/\(request.artifactID).png"
        )
    }

    func exportMessage(_ request: ExportMessageRequest) async throws -> ExportMessageResponse {
        ExportMessageResponse(exportPath: "/tmp/\(request.messageID).\(request.format)", note: "Exported message")
    }

    func getAllToolConsentData(_ request: GetAllToolConsentDataRequest = .init()) async throws -> GetAllToolConsentDataResponse {
        ToolConsentDataResponse(consentedTools: ["screen_share", "browser_context"])
    }

    func getAvailableVoices(_ request: GetAvailableVoicesRequest = .init()) async throws -> GetAvailableVoicesResponse {
        AvailableVoicesResponse(voices: ["Orion", "Lyra", "Nova"])
    }

    func getBot(_ request: GetBotRequest) async throws -> GetBotResponse {
        BotResponse(botID: request.botID, name: "Observed Bot", prompt: "Stub prompt")
    }

    func getTermsOfServiceVersion(_ request: GetTermsOfServiceVersionRequest = .init()) async throws -> GetTermsOfServiceVersionResponse {
        TermsOfServiceVersionResponse(version: "clean-room-v1")
    }

    func getUserStatus(_ request: GetUserStatusRequest = .init()) async throws -> GetUserStatusResponse {
        UserStatusResponse(accountName: NSFullUserName(), canUseGemini: true, detail: "Local stub user")
    }

    func listBots(_ request: ListBotsRequest = .init()) async throws -> ListBotsResponse {
        BotListResponse(bots: [
            BotResponse(botID: UUID().uuidString, name: "Research", prompt: "Research helper"),
            BotResponse(botID: UUID().uuidString, name: "Coding", prompt: "Coding helper"),
        ])
    }

    func listConversationTurns(_ request: ListConversationTurnsRequest) async throws -> ListConversationTurnsResponse {
        ConversationTurnListResponse(conversationID: request.conversationID, turns: chatStore.messages)
    }

    func listConversations(_ request: ListConversationsRequest = .init()) async throws -> ListConversationsResponse {
        ConversationListResponse(conversations: chatStore.conversations)
    }

    func listGeminiAppArtifacts(_ request: ListGeminiAppArtifactsRequest = .init()) async throws -> ListGeminiAppArtifactsResponse {
        ArtifactListResponse(artifacts: [
            ArtifactRecord(id: UUID().uuidString, type: "code", title: "Scaffold module map"),
            ArtifactRecord(id: UUID().uuidString, type: "deep_research", title: "Reverse engineering notes"),
        ])
    }

    func listGeminiNotebooks(_ request: ListGeminiNotebooksRequest = .init()) async throws -> ListGeminiNotebooksResponse {
        NotebookListResponse(notebooks: [
            ConversationSummary(id: UUID().uuidString, title: "Implementation map"),
            ConversationSummary(id: UUID().uuidString, title: "Port backlog"),
        ])
    }

    func processQuery(_ request: ProcessQueryRequest) async throws -> ProcessQueryResponse {
        let conversationID = request.conversationID ?? UUID().uuidString
        let attachmentNote = request.attachments.isEmpty ? "" : " with attachments \(request.attachments.joined(separator: ", "))"
        let tempNote = request.temporaryChat ? " [temporary]" : ""
        return ProcessQueryResponse(
            conversationID: conversationID,
            outputText: "Stub response for “\(request.query)”\(attachmentNote)\(tempNote).",
            citations: []
        )
    }

    func processSession(_ request: ProcessSessionRequest) async throws -> ProcessSessionResponse {
        ProcessSessionResponse(sessionID: request.sessionID, state: "active", note: "Handled event \(request.event)")
    }

    func readUserPreferences(_ request: ReadUserPreferencesRequest = .init()) async throws -> ReadUserPreferencesResponse {
        UserPreferences(selectedModel: "Fast", temporaryChatEnabled: false, launcherShortcutsEnabled: true)
    }

    func recordBotUsage(_ request: RecordBotUsageRequest) async throws -> RecordBotUsageResponse {
        RobinOperationResponse(method: RobinRPCMethod.recordBotUsage.rawValue, note: "\(request.botID):\(request.action)")
    }

    func searchConversationHistory(_ request: SearchConversationHistoryRequest) async throws -> SearchConversationHistoryResponse {
        let loweredQuery = request.query.lowercased()
        let matches = chatStore.conversations.filter { $0.title.lowercased().contains(loweredQuery) }
        return ConversationListResponse(conversations: Array(matches.prefix(request.limit)))
    }

    func updateBot(_ request: UpdateBotRequest) async throws -> UpdateBotResponse {
        BotResponse(botID: request.botID ?? UUID().uuidString, name: request.name, prompt: request.prompt)
    }

    func updateConversation(_ request: UpdateConversationRequest) async throws -> UpdateConversationResponse {
        request
    }

    func updateUserPreferences(_ request: UpdateUserPreferencesRequest) async throws -> UpdateUserPreferencesResponse {
        RobinOperationResponse(method: RobinRPCMethod.updateUserPreferences.rawValue, note: "Updated user preferences")
    }

    func writeFeedback(_ request: WriteFeedbackRequest) async throws -> WriteFeedbackResponse {
        RobinOperationResponse(method: RobinRPCMethod.writeFeedback.rawValue, note: "Feedback rating \(request.rating)")
    }
}
