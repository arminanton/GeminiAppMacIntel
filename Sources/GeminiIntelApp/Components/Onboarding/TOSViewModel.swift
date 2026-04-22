import Combine
import Foundation

@MainActor
final class TOSViewModel: ObservableObject {
    @Published var currentVersion: String = ""
    @Published var acceptedVersion: String?

    private let tosService: TOSConsentServiceImpl

    init(tosService: TOSConsentServiceImpl = TOSConsentServiceImpl()) {
        self.tosService = tosService
        self.currentVersion = ManifestConstants.observedBundleVersion
        self.acceptedVersion = tosService.acceptedVersion()
    }

    func acceptLatest() {
        tosService.accept(version: currentVersion)
        acceptedVersion = currentVersion
    }

    func requiresAcceptance() -> Bool {
        acceptedVersion != currentVersion
    }
}
