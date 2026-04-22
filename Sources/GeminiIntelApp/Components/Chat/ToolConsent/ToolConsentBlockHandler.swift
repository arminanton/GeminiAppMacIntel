import Foundation

@MainActor
final class ToolConsentBlockHandler {
    private let store: ToolConsentStore

    init(store: ToolConsentStore = ToolConsentStore()) {
        self.store = store
    }

    func allConsents() -> [ToolConsentRecord] {
        store.records
    }

    func setConsent(_ granted: Bool, for kind: ToolConsentKind, note: String = "") {
        store.set(granted, for: kind, note: note)
    }

    func grantedToolIdentifiers() -> [String] {
        store.grantedKinds().map(\.rawValue)
    }
}
