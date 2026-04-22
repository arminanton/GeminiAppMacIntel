import Foundation

@MainActor
final class StartupTaskOrchestratorImpl {
    private let browserService: BrowserServiceImpl
    private let permissionsService: PermissionsServiceImpl
    private let logger = StreamzLoggerServiceImpl()

    init(
        browserService: BrowserServiceImpl = BrowserServiceImpl(),
        permissionsService: PermissionsServiceImpl = PermissionsServiceImpl()
    ) {
        self.browserService = browserService
        self.permissionsService = permissionsService
    }

    func run() {
        logger.log(event: "startup.begin", metadata: [
            "permissions": permissionsService.currentSummary()
        ])

        if let binaryPath = ProcessInfo.processInfo.environment["GEMINI_INTEL_INSTALL_NATIVE_MESSAGING_BIN"] {
            _ = try? browserService.installNativeMessagingManifest(binaryPath: binaryPath)
            logger.log(event: "startup.nativeMessaging.installed")
        }
    }
}
