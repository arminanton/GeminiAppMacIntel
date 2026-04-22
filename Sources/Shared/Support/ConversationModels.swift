
import Foundation

public enum MessageRole: String, Codable, Hashable, Sendable {
    case system
    case user
    case assistant
    case tool
}

public struct ConversationMessage: Identifiable, Codable, Hashable, Sendable {
    public let id: UUID
    public var role: MessageRole
    public var text: String
    public var timestamp: Date
    public var attachments: [String]

    public init(
        id: UUID = UUID(),
        role: MessageRole,
        text: String,
        timestamp: Date = Date(),
        attachments: [String] = []
    ) {
        self.id = id
        self.role = role
        self.text = text
        self.timestamp = timestamp
        self.attachments = attachments
    }
}

public struct ConversationSummary: Identifiable, Codable, Hashable, Sendable {
    public let id: String
    public var title: String
    public var updatedAt: Date

    public init(id: String, title: String, updatedAt: Date = Date()) {
        self.id = id
        self.title = title
        self.updatedAt = updatedAt
    }
}

public struct ArtifactRecord: Identifiable, Codable, Hashable, Sendable {
    public let id: String
    public var type: String
    public var title: String
    public var remoteURL: String?

    public init(id: String, type: String, title: String, remoteURL: String? = nil) {
        self.id = id
        self.type = type
        self.title = title
        self.remoteURL = remoteURL
    }
}
