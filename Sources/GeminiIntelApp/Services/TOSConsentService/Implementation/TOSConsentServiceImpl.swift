
import Foundation

@MainActor
final class TOSConsentServiceImpl {
    private let defaults = UserDefaults.standard
    private let acceptedVersionKey = "GeminiIntel.TOS.AcceptedVersion"

    func acceptedVersion() -> String? {
        defaults.string(forKey: acceptedVersionKey)
    }

    func accept(version: String) {
        defaults.set(version, forKey: acceptedVersionKey)
    }
}
