
import Combine
import Foundation

@MainActor
final class SettingsViewModel: ObservableObject {
    @Published var shortcuts: [ShortcutDescriptor] = ShortcutDescriptor.defaults
    @Published var loginItemEnabled: Bool = false
    @Published var permissionsSummary: String = ""

    private let permissionsService: PermissionsServiceImpl

    init(permissionsService: PermissionsServiceImpl = PermissionsServiceImpl()) {
        self.permissionsService = permissionsService
        refresh()
    }

    func refresh() {
        permissionsSummary = permissionsService.currentSummary()
    }
}
