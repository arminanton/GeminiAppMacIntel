
import Foundation

/// Distributed notification names observed between the launcher helper and GUI app.
public enum LauncherNotification: String, CaseIterable, Codable, Sendable {
    case globalShortcutConfigDidChange = ".launcher.globalShortcutConfigDidChange"
    case loginItemConfigDidChange = ".launcher.loginItemConfigDidChange"
    case openApp = ".launcher.openApp"
    case openAppWithScreenshot = ".launcher.openAppWithScreenshot"
    case openMinichat = ".launcher.openMinichat"
    case pauseShortcutMonitors = ".launcher.pauseShortcutMonitors"
    case shortcutMonitorsPaused = ".launcher.shortcutMonitorsPaused"

    public var name: Notification.Name {
        Notification.Name(rawValue: rawValue)
    }
}

public enum LauncherNotificationKey {
    public static let triggerKey = "triggerKey"
    public static let route = "route"
    public static let timestamp = "timestamp"
}
