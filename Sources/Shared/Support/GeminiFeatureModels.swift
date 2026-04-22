import Foundation

public enum AppModelPreset: String, CaseIterable, Codable, Hashable, Identifiable, Sendable {
    case fast = "Fast"
    case pro = "Pro"
    case thinking = "Thinking"

    public var id: String { rawValue }

    public var subtitle: String {
        switch self {
        case .fast:
            return "Balanced speed and quality"
        case .pro:
            return "Higher quality, slower responses"
        case .thinking:
            return "Longer-chain reasoning mode"
        }
    }
}

public enum ToolConsentKind: String, CaseIterable, Codable, Hashable, Identifiable, Sendable {
    case screenShare = "screen_share"
    case browserContext = "browser_context"
    case microphone = "microphone"
    case camera = "camera"
    case location = "location"
    case drive = "drive"
    case photos = "photos"
    case notebookLM = "notebooklm"
    case extensions = "extensions"

    public var id: String { rawValue }

    public var title: String {
        switch self {
        case .screenShare:
            return "Screen share"
        case .browserContext:
            return "Browser context"
        case .microphone:
            return "Microphone"
        case .camera:
            return "Camera"
        case .location:
            return "Location"
        case .drive:
            return "Drive"
        case .photos:
            return "Photos"
        case .notebookLM:
            return "NotebookLM"
        case .extensions:
            return "Extensions"
        }
    }

    public var detail: String {
        switch self {
        case .screenShare:
            return "Allows screenshots and live display capture."
        case .browserContext:
            return "Allows page context from the browser companion."
        case .microphone:
            return "Allows voice input and Gemini Live audio capture."
        case .camera:
            return "Allows future camera capture workflows."
        case .location:
            return "Allows locale/location-aware responses."
        case .drive:
            return "Allows attaching Drive items."
        case .photos:
            return "Allows attaching local or synced photos."
        case .notebookLM:
            return "Allows notebook selection and source linking."
        case .extensions:
            return "Allows browser extension communication."
        }
    }
}

public struct ToolConsentRecord: Identifiable, Codable, Hashable, Sendable {
    public var kind: ToolConsentKind
    public var isGranted: Bool
    public var updatedAt: Date
    public var note: String

    public init(
        kind: ToolConsentKind,
        isGranted: Bool = false,
        updatedAt: Date = Date(),
        note: String = ""
    ) {
        self.kind = kind
        self.isGranted = isGranted
        self.updatedAt = updatedAt
        self.note = note
    }

    public var id: String { kind.rawValue }
}

public struct PickerItem: Identifiable, Codable, Hashable, Sendable {
    public var id: String
    public var title: String
    public var subtitle: String
    public var isSelected: Bool
    public var metadata: [String: String]

    public init(
        id: String = UUID().uuidString,
        title: String,
        subtitle: String = "",
        isSelected: Bool = false,
        metadata: [String: String] = [:]
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.isSelected = isSelected
        self.metadata = metadata
    }
}

public enum MediaKind: String, Codable, Hashable, Sendable {
    case image
    case video
    case screenshot
    case file
    case photo
    case driveDocument
    case notebookSource
}

public struct MediaAttachmentRecord: Identifiable, Codable, Hashable, Sendable {
    public var id: String
    public var title: String
    public var subtitle: String
    public var kind: MediaKind
    public var localPath: String?
    public var remoteURL: String?
    public var createdAt: Date

    public init(
        id: String = UUID().uuidString,
        title: String,
        subtitle: String = "",
        kind: MediaKind,
        localPath: String? = nil,
        remoteURL: String? = nil,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.kind = kind
        self.localPath = localPath
        self.remoteURL = remoteURL
        self.createdAt = createdAt
    }
}

public struct BrowserContextSnapshot: Identifiable, Codable, Hashable, Sendable {
    public var id: String
    public var title: String
    public var url: String
    public var selectedText: String
    public var htmlDumpPath: String?
    public var capturedAt: Date

    public init(
        id: String = UUID().uuidString,
        title: String,
        url: String,
        selectedText: String = "",
        htmlDumpPath: String? = nil,
        capturedAt: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.url = url
        self.selectedText = selectedText
        self.htmlDumpPath = htmlDumpPath
        self.capturedAt = capturedAt
    }
}

public struct AccessibilityElementSnapshot: Identifiable, Codable, Hashable, Sendable {
    public var id: String
    public var applicationName: String
    public var role: String
    public var title: String
    public var value: String
    public var frameDescription: String
    public var capturedAt: Date

    public init(
        id: String = UUID().uuidString,
        applicationName: String,
        role: String,
        title: String,
        value: String,
        frameDescription: String,
        capturedAt: Date = Date()
    ) {
        self.id = id
        self.applicationName = applicationName
        self.role = role
        self.title = title
        self.value = value
        self.frameDescription = frameDescription
        self.capturedAt = capturedAt
    }
}

public struct PollingJobState: Identifiable, Codable, Hashable, Sendable {
    public var id: String
    public var kind: String
    public var status: String
    public var progress: Double
    public var detail: String
    public var updatedAt: Date

    public init(
        id: String = UUID().uuidString,
        kind: String,
        status: String,
        progress: Double,
        detail: String,
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.kind = kind
        self.status = status
        self.progress = progress
        self.detail = detail
        self.updatedAt = updatedAt
    }
}

public struct LiveSessionState: Codable, Hashable, Sendable {
    public var isActive: Bool
    public var microphoneEnabled: Bool
    public var audioOutputEnabled: Bool
    public var screenShareEnabled: Bool
    public var selectedVoice: String?
    public var sharedTarget: String?
    public var startedAt: Date?

    public init(
        isActive: Bool = false,
        microphoneEnabled: Bool = true,
        audioOutputEnabled: Bool = true,
        screenShareEnabled: Bool = false,
        selectedVoice: String? = nil,
        sharedTarget: String? = nil,
        startedAt: Date? = nil
    ) {
        self.isActive = isActive
        self.microphoneEnabled = microphoneEnabled
        self.audioOutputEnabled = audioOutputEnabled
        self.screenShareEnabled = screenShareEnabled
        self.selectedVoice = selectedVoice
        self.sharedTarget = sharedTarget
        self.startedAt = startedAt
    }
}

public struct ExtensionStatusRecord: Identifiable, Codable, Hashable, Sendable {
    public var id: String
    public var name: String
    public var isInstalled: Bool
    public var detail: String

    public init(id: String = UUID().uuidString, name: String, isInstalled: Bool, detail: String) {
        self.id = id
        self.name = name
        self.isInstalled = isInstalled
        self.detail = detail
    }
}

public struct MetricRecord: Identifiable, Codable, Hashable, Sendable {
    public var id: String
    public var name: String
    public var value: Double
    public var unit: String
    public var timestamp: Date
    public var metadata: [String: String]

    public init(
        id: String = UUID().uuidString,
        name: String,
        value: Double,
        unit: String,
        timestamp: Date = Date(),
        metadata: [String: String] = [:]
    ) {
        self.id = id
        self.name = name
        self.value = value
        self.unit = unit
        self.timestamp = timestamp
        self.metadata = metadata
    }
}
