
import Foundation

public struct ChromeNativeMessagingManifest: Codable, Hashable, Sendable {
    public var name: String
    public var description: String
    public var path: String
    public var type: String
    public var allowedOrigins: [String]

    enum CodingKeys: String, CodingKey {
        case name
        case description
        case path
        case type
        case allowedOrigins = "allowed_origins"
    }

    public init(
        name: String,
        description: String,
        path: String,
        type: String = "stdio",
        allowedOrigins: [String]
    ) {
        self.name = name
        self.description = description
        self.path = path
        self.type = type
        self.allowedOrigins = allowedOrigins
    }

    public static let observedExtensionIDs: [String] = [
        "elodpogpfcinehhjanfmoocfkmojjmce",
        "plaeniloeifmajgdcaonhdnolpfjfhdg",
        "bcchonjkefjaplocnihbnnfegialmkpl",
    ]

    public static func observedTemplate(binaryPath: String) -> ChromeNativeMessagingManifest {
        ChromeNativeMessagingManifest(
            name: "com.example.geminiintel.client",
            description: "Native helper process for the GeminiIntel browser companion component extension.",
            path: binaryPath,
            allowedOrigins: observedExtensionIDs.map { "chrome-extension://\($0)/" }
        )
    }
}
