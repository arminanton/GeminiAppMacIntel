
import Foundation

/// Clean-room route model derived from observed Gemini web routes embedded in the macOS bundle.
public struct AppRoute: Codable, Hashable, Identifiable, Sendable {
    public let path: String

    public var id: String { path }

    public init(path: String) {
        self.path = path
    }

    public static let baseURL = URL(string: "https://gemini.google.com")!

    public var url: URL {
        if let url = URL(string: path), url.scheme != nil {
            return url
        }
        let normalizedPath = path.hasPrefix("/") ? path : "/\(path)"
        return Self.baseURL.appending(path: normalizedPath)
    }

    public var label: String {
        switch path {
        case "/", "":
            return "Home"
        case "/bespoke":
            return "Bespoke"
        case "/contentfilters":
            return "Content filters"
        case "/extensions":
            return "Extensions"
        case "/faq":
            return "FAQ"
        case "/faq#citation":
            return "FAQ citations"
        case "/gems/create":
            return "Create Gem"
        case "/import":
            return "Import"
        case "/personalization-settings":
            return "Personalization"
        case "/remote-browser-data":
            return "Remote browser data"
        case "/saved-info":
            return "Saved info"
        case "/sharing":
            return "Sharing"
        case "/updates":
            return "Updates"
        default:
            return path
        }
    }

    public static let home = AppRoute(path: "/")
    public static let bespoke = AppRoute(path: "/bespoke")
    public static let contentFilters = AppRoute(path: "/contentfilters")
    public static let extensions = AppRoute(path: "/extensions")
    public static let faq = AppRoute(path: "/faq")
    public static let faqCitation = AppRoute(path: "/faq#citation")
    public static let createGem = AppRoute(path: "/gems/create")
    public static let importContent = AppRoute(path: "/import")
    public static let personalizationSettings = AppRoute(path: "/personalization-settings")
    public static let remoteBrowserData = AppRoute(path: "/remote-browser-data")
    public static let savedInfo = AppRoute(path: "/saved-info")
    public static let sharing = AppRoute(path: "/sharing")
    public static let updates = AppRoute(path: "/updates")

    public static let observed: [AppRoute] = [
        .home,
        .bespoke,
        .contentFilters,
        .extensions,
        .faq,
        .faqCitation,
        .createGem,
        .importContent,
        .personalizationSettings,
        .remoteBrowserData,
        .savedInfo,
        .sharing,
        .updates,
    ]
}
