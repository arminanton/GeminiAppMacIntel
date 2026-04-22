
import Foundation

public struct RobinEmptyRequest: Codable, Hashable, Sendable {
    public init() {}
}

public struct RobinOperationResponse: Codable, Hashable, Sendable {
    public var ok: Bool
    public var method: String
    public var note: String

    public init(ok: Bool = true, method: String, note: String) {
        self.ok = ok
        self.method = method
        self.note = note
    }
}

public struct TermsOfServiceAcceptanceRequest: Codable, Hashable, Sendable {
    public var version: String
    public var acceptedAt: Date

    public init(version: String, acceptedAt: Date = Date()) {
        self.version = version
        self.acceptedAt = acceptedAt
    }
}

public typealias AcceptTermsOfServiceRequest = TermsOfServiceAcceptanceRequest
public typealias AcceptTermsOfServiceResponse = RobinOperationResponse

public struct QuotaStatusResponse: Codable, Hashable, Sendable {
    public var remainingQueries: Int
    public var resetDescription: String
}

public typealias CheckGeminiQuotaRequest = RobinEmptyRequest
public typealias CheckGeminiQuotaResponse = QuotaStatusResponse

public struct BotMutationRequest: Codable, Hashable, Sendable {
    public var botID: String?
    public var name: String
    public var prompt: String

    public init(botID: String? = nil, name: String, prompt: String) {
        self.botID = botID
        self.name = name
        self.prompt = prompt
    }
}

public struct BotResponse: Codable, Hashable, Sendable {
    public var botID: String
    public var name: String
    public var prompt: String
}

public typealias CreateBotRequest = BotMutationRequest
public typealias CreateBotResponse = BotResponse
public typealias UpdateBotRequest = BotMutationRequest
public typealias UpdateBotResponse = BotResponse

public struct BotIDRequest: Codable, Hashable, Sendable {
    public var botID: String

    public init(botID: String) {
        self.botID = botID
    }
}

public typealias DeleteBotRequest = BotIDRequest
public typealias DeleteBotResponse = RobinOperationResponse
public typealias GetBotRequest = BotIDRequest
public typealias GetBotResponse = BotResponse

public struct BotListResponse: Codable, Hashable, Sendable {
    public var bots: [BotResponse]
}

public typealias ListBotsRequest = RobinEmptyRequest
public typealias ListBotsResponse = BotListResponse

public struct NotebookSourceMutationRequest: Codable, Hashable, Sendable {
    public var notebookID: String
    public var title: String
    public var sourceURL: String

    public init(notebookID: String, title: String, sourceURL: String) {
        self.notebookID = notebookID
        self.title = title
        self.sourceURL = sourceURL
    }
}

public struct NotebookSourceResponse: Codable, Hashable, Sendable {
    public var notebookID: String
    public var sourceID: String
    public var title: String
    public var sourceURL: String
}

public typealias CreateNotebookSourceRequest = NotebookSourceMutationRequest
public typealias CreateNotebookSourceResponse = NotebookSourceResponse

public struct NotebookSourceIDRequest: Codable, Hashable, Sendable {
    public var notebookID: String
    public var sourceID: String
}

public typealias DeleteNotebookSourceRequest = NotebookSourceIDRequest
public typealias DeleteNotebookSourceResponse = RobinOperationResponse

public struct SharedConversationRequest: Codable, Hashable, Sendable {
    public var conversationID: String
    public var title: String?

    public init(conversationID: String, title: String? = nil) {
        self.conversationID = conversationID
        self.title = title
    }
}

public struct SharedConversationResponse: Codable, Hashable, Sendable {
    public var conversationID: String
    public var shareURL: String
}

public typealias CreateSharedConversationRequest = SharedConversationRequest
public typealias CreateSharedConversationResponse = SharedConversationResponse

public struct ConversationIDRequest: Codable, Hashable, Sendable {
    public var conversationID: String

    public init(conversationID: String) {
        self.conversationID = conversationID
    }
}

public struct ConversationResponse: Codable, Hashable, Sendable {
    public var conversationID: String
    public var title: String
    public var note: String
}

public typealias DeleteConversationRequest = ConversationIDRequest
public typealias DeleteConversationResponse = RobinOperationResponse
public typealias UpdateConversationRequest = ConversationResponse
public typealias UpdateConversationResponse = ConversationResponse

public struct DownloadGeneratedImageRequest: Codable, Hashable, Sendable {
    public var artifactID: String
    public var destinationPath: String?
}

public struct DownloadGeneratedImageResponse: Codable, Hashable, Sendable {
    public var artifactID: String
    public var localPath: String
}

public struct ExportMessageRequest: Codable, Hashable, Sendable {
    public var messageID: String
    public var format: String
}

public struct ExportMessageResponse: Codable, Hashable, Sendable {
    public var exportPath: String
    public var note: String
}

public struct ToolConsentDataResponse: Codable, Hashable, Sendable {
    public var consentedTools: [String]
}

public typealias GetAllToolConsentDataRequest = RobinEmptyRequest
public typealias GetAllToolConsentDataResponse = ToolConsentDataResponse

public struct AvailableVoicesResponse: Codable, Hashable, Sendable {
    public var voices: [String]
}

public typealias GetAvailableVoicesRequest = RobinEmptyRequest
public typealias GetAvailableVoicesResponse = AvailableVoicesResponse

public struct TermsOfServiceVersionResponse: Codable, Hashable, Sendable {
    public var version: String
}

public typealias GetTermsOfServiceVersionRequest = RobinEmptyRequest
public typealias GetTermsOfServiceVersionResponse = TermsOfServiceVersionResponse

public struct UserStatusResponse: Codable, Hashable, Sendable {
    public var accountName: String
    public var canUseGemini: Bool
    public var detail: String
}

public typealias GetUserStatusRequest = RobinEmptyRequest
public typealias GetUserStatusResponse = UserStatusResponse

public struct ConversationTurnListResponse: Codable, Hashable, Sendable {
    public var conversationID: String
    public var turns: [ConversationMessage]
}

public typealias ListConversationTurnsRequest = ConversationIDRequest
public typealias ListConversationTurnsResponse = ConversationTurnListResponse

public struct ConversationListResponse: Codable, Hashable, Sendable {
    public var conversations: [ConversationSummary]
}

public typealias ListConversationsRequest = RobinEmptyRequest
public typealias ListConversationsResponse = ConversationListResponse

public struct ArtifactListResponse: Codable, Hashable, Sendable {
    public var artifacts: [ArtifactRecord]
}

public typealias ListGeminiAppArtifactsRequest = RobinEmptyRequest
public typealias ListGeminiAppArtifactsResponse = ArtifactListResponse

public struct NotebookListResponse: Codable, Hashable, Sendable {
    public var notebooks: [ConversationSummary]
}

public typealias ListGeminiNotebooksRequest = RobinEmptyRequest
public typealias ListGeminiNotebooksResponse = NotebookListResponse

public struct ProcessQueryRequest: Codable, Hashable, Sendable {
    public var query: String
    public var conversationID: String?
    public var attachments: [String]
    public var temporaryChat: Bool

    public init(
        query: String,
        conversationID: String? = nil,
        attachments: [String] = [],
        temporaryChat: Bool = false
    ) {
        self.query = query
        self.conversationID = conversationID
        self.attachments = attachments
        self.temporaryChat = temporaryChat
    }
}

public struct ProcessQueryResponse: Codable, Hashable, Sendable {
    public var conversationID: String
    public var outputText: String
    public var citations: [String]
}

public struct ProcessSessionRequest: Codable, Hashable, Sendable {
    public var sessionID: String
    public var event: String
    public var payload: [String: String]

    public init(sessionID: String, event: String, payload: [String: String] = [:]) {
        self.sessionID = sessionID
        self.event = event
        self.payload = payload
    }
}

public struct ProcessSessionResponse: Codable, Hashable, Sendable {
    public var sessionID: String
    public var state: String
    public var note: String
}

public struct UserPreferences: Codable, Hashable, Sendable {
    public var selectedModel: String
    public var temporaryChatEnabled: Bool
    public var launcherShortcutsEnabled: Bool

    public init(
        selectedModel: String = "Fast",
        temporaryChatEnabled: Bool = false,
        launcherShortcutsEnabled: Bool = true
    ) {
        self.selectedModel = selectedModel
        self.temporaryChatEnabled = temporaryChatEnabled
        self.launcherShortcutsEnabled = launcherShortcutsEnabled
    }
}

public typealias ReadUserPreferencesRequest = RobinEmptyRequest
public typealias ReadUserPreferencesResponse = UserPreferences
public typealias UpdateUserPreferencesRequest = UserPreferences
public typealias UpdateUserPreferencesResponse = RobinOperationResponse

public struct BotUsageRequest: Codable, Hashable, Sendable {
    public var botID: String
    public var action: String
}

public typealias RecordBotUsageRequest = BotUsageRequest
public typealias RecordBotUsageResponse = RobinOperationResponse

public struct SearchConversationHistoryRequest: Codable, Hashable, Sendable {
    public var query: String
    public var limit: Int

    public init(query: String, limit: Int = 20) {
        self.query = query
        self.limit = limit
    }
}

public typealias SearchConversationHistoryResponse = ConversationListResponse

public struct FeedbackRequest: Codable, Hashable, Sendable {
    public var messageID: String?
    public var rating: Int
    public var text: String

    public init(messageID: String? = nil, rating: Int, text: String) {
        self.messageID = messageID
        self.rating = rating
        self.text = text
    }
}

public typealias WriteFeedbackRequest = FeedbackRequest
public typealias WriteFeedbackResponse = RobinOperationResponse
