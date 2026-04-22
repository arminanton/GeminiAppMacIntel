
import Foundation

@MainActor
final class LoginItemManager {
    private let defaults = UserDefaults.standard
    private let key = "GeminiIntelLauncher.LoginItemEnabled"

    var isEnabled: Bool {
        defaults.bool(forKey: key)
    }

    func setEnabled(_ enabled: Bool) {
        defaults.set(enabled, forKey: key)
        DistributedNotificationCenter.default().post(
            name: LauncherNotification.loginItemConfigDidChange.name,
            object: nil,
            userInfo: nil,
            options: [.deliverImmediately]
        )
    }
}
