
import AppKit

@MainActor
final class AppMenu: NSObject {
    private let statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
    private let windowManager: WindowManager
    private let appState: AppState
    private let permissionsService: PermissionsServiceImpl

    init(
        windowManager: WindowManager,
        appState: AppState,
        permissionsService: PermissionsServiceImpl
    ) {
        self.windowManager = windowManager
        self.appState = appState
        self.permissionsService = permissionsService
    }

    func install() {
        if let button = statusItem.button {
            button.title = "Gemini"
        }

        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Open Gemini", action: #selector(openApp), keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Open Mini Chat", action: #selector(openMinichat), keyEquivalent: ""))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Permissions Summary", action: #selector(showPermissionsSummary), keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Quit GeminiIntel", action: #selector(quit), keyEquivalent: "q"))
        menu.items.forEach { $0.target = self }

        statusItem.menu = menu
    }

    @objc private func openApp() {
        windowManager.openApp(route: .home)
    }

    @objc private func openMinichat() {
        windowManager.openMinichat()
    }

    @objc private func showPermissionsSummary() {
        let summary = permissionsService.currentSummary()
        appState.lastLauncherEvent = summary
    }

    @objc private func quit() {
        NSApp.terminate(nil)
    }
}
