
import AppKit
import Foundation

@MainActor
@main
final class LauncherAppDelegate: NSObject, NSApplicationDelegate {
    private let guiAppController = GUIAppController()
    private let globalHotKeyManager = GlobalHotKeyManager()
    private let optionDoubleTapMonitor = OptionDoubleTapMonitor()
    private let loginItemManager = LoginItemManager()

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.accessory)

        registerDefaultShortcuts()
        optionDoubleTapMonitor.start { [weak self] in
            self?.guiAppController.openApp()
        }

        if loginItemManager.isEnabled {
            DistributedNotificationCenter.default().post(
                name: LauncherNotification.loginItemConfigDidChange.name,
                object: nil,
                userInfo: nil,
                options: [.deliverImmediately]
            )
        }
    }

    func applicationWillTerminate(_ notification: Notification) {
        optionDoubleTapMonitor.stop()
        globalHotKeyManager.unregisterAll()
    }

    private func registerDefaultShortcuts() {
        globalHotKeyManager.register(.openApp) { [weak self] in
            self?.guiAppController.openApp()
        }

        globalHotKeyManager.register(.openMinichat) { [weak self] in
            self?.guiAppController.openMinichat()
        }

        globalHotKeyManager.register(.openAppWithScreenshot) { [weak self] in
            self?.guiAppController.openAppWithScreenshot(triggerKey: ShortcutDescriptor.openAppWithScreenshot.displayString)
        }
    }
}
