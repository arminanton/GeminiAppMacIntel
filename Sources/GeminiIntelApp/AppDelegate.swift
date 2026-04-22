import AppKit
import SwiftUI

@MainActor
@main
final class AppDelegate: NSObject, NSApplicationDelegate {
    private let appState = AppState()
    private let chatStore = ChatStore()
    private lazy var chatService = RobinChatServiceImpl(chatStore: chatStore)
    private lazy var permissionsService = PermissionsServiceImpl()
    private lazy var browserService = BrowserServiceImpl()
    private lazy var startupTasks = StartupTaskOrchestratorImpl(
        browserService: browserService,
        permissionsService: permissionsService
    )
    private lazy var lifecycleService = AppLifecycleServiceImpl()
    private lazy var windowManager = WindowManager(
        appState: appState,
        chatStore: chatStore,
        chatService: chatService
    )
    private lazy var appMenu = AppMenu(
        windowManager: windowManager,
        appState: appState,
        permissionsService: permissionsService
    )
    private let updater = AppUpdater()
    private var notificationObservers: [NSObjectProtocol] = []

    func applicationDidFinishLaunching(_ notification: Notification) {
        let launchArguments = ProcessInfo.processInfo.arguments

        LoggerConfigurator.configure(subsystem: "com.example.GeminiIntel")
        NSApp.setActivationPolicy(
            LaunchHelper.shouldUseRegularActivationPolicy(arguments: launchArguments) ? .regular : .accessory
        )

        appMenu.install()
        windowManager.prepare()
        updater.prepareForLaunch(channel: ManifestConstants.observedUpdateChannel)
        lifecycleService.start()

        if !LaunchHelper.shouldSkipStartupTasks(arguments: launchArguments) {
            startupTasks.run()
        }

        registerLauncherNotifications()

        if LaunchHelper.shouldOpenAtLaunch(arguments: launchArguments) {
            let prefillText = LaunchHelper.prefillText(arguments: launchArguments)

            if LaunchHelper.shouldOpenMinichatAtLaunch(arguments: launchArguments) {
                windowManager.openMinichat(prefillText: prefillText)
            } else {
                windowManager.openApp(route: .home, prefillText: prefillText)
            }
        }
    }

    func applicationWillTerminate(_ notification: Notification) {
        notificationObservers.forEach { DistributedNotificationCenter.default().removeObserver($0) }
        notificationObservers.removeAll()
        lifecycleService.stop()
    }

    private func registerLauncherNotifications() {
        let center = DistributedNotificationCenter.default()
        notificationObservers = LauncherNotification.allCases.map { notification in
            center.addObserver(
                forName: notification.name,
                object: nil,
                queue: .main
            ) { [weak self] note in
                self?.handleLauncherNotification(notification, note: note)
            }
        }
    }

    private func handleLauncherNotification(_ notification: LauncherNotification, note: Notification) {
        switch notification {
        case .openApp:
            windowManager.openApp(route: .home)
        case .openMinichat:
            windowManager.openMinichat()
        case .openAppWithScreenshot:
            let triggerKey = note.userInfo?[LauncherNotificationKey.triggerKey] as? String
            windowManager.openApp(
                route: .home,
                prefillText: triggerKey.map { "Triggered from \($0)." },
                captureScreenshot: true
            )
        case .globalShortcutConfigDidChange:
            appState.lastLauncherEvent = "Shortcuts changed"
        case .loginItemConfigDidChange:
            appState.lastLauncherEvent = "Login item changed"
        case .pauseShortcutMonitors:
            appState.lastLauncherEvent = "Shortcut monitors paused"
        case .shortcutMonitorsPaused:
            appState.lastLauncherEvent = "Shortcut monitors confirmed paused"
        }
    }
}
