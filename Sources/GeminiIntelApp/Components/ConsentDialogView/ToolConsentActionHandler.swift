import Foundation

@MainActor
final class ToolConsentActionHandler {
    private let permissionsService: PermissionsServiceImpl
    private let store: ToolConsentStore

    init(
        permissionsService: PermissionsServiceImpl = PermissionsServiceImpl(),
        store: ToolConsentStore = ToolConsentStore()
    ) {
        self.permissionsService = permissionsService
        self.store = store
    }

    @discardableResult
    func requestConsent(for kind: ToolConsentKind) -> Bool {
        let granted: Bool
        switch kind {
        case .screenShare:
            granted = permissionsService.screenCaptureGranted(prompt: true)
        case .microphone:
            granted = permissionsService.microphoneGranted()
        case .camera:
            granted = permissionsService.cameraGranted()
        case .browserContext, .drive, .photos, .notebookLM, .extensions, .location:
            granted = true
        }

        store.set(granted, for: kind, note: granted ? "Granted locally" : "Not granted")
        return granted
    }

    func revokeConsent(for kind: ToolConsentKind) {
        store.set(false, for: kind, note: "Revoked locally")
    }
}
