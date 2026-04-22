import Foundation

@MainActor
final class AccountLinkingServiceImpl {
    private let defaults = UserDefaults.standard
    private let key = "GeminiIntel.LinkedProviders"

    func providers() -> [PickerItem] {
        [
            PickerItem(title: "Google Drive", subtitle: "Documents and files"),
            PickerItem(title: "Google Photos", subtitle: "Photos and screenshots"),
            PickerItem(title: "NotebookLM", subtitle: "Notes and sources")
        ]
    }

    func linkedProviders() -> Set<String> {
        Set(defaults.stringArray(forKey: key) ?? [])
    }

    func isLinked(provider: String) -> Bool {
        linkedProviders().contains(provider)
    }

    func setLinked(_ linked: Bool, provider: String) {
        var providers = linkedProviders()
        if linked {
            providers.insert(provider)
        } else {
            providers.remove(provider)
        }
        defaults.set(Array(providers).sorted(), forKey: key)
    }

    func linkingURL(for provider: String) -> URL? {
        let slug = provider.lowercased().replacingOccurrences(of: " ", with: "-")
        return URL(string: "https://gemini.google.com/extensions#\(slug)")
    }
}
