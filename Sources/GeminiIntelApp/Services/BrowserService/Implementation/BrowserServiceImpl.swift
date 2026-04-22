import AppKit
import Foundation

@MainActor
final class BrowserServiceImpl {
    private let contextStore: BrowserContextStore

    init(contextStore: BrowserContextStore = BrowserContextStore()) {
        self.contextStore = contextStore
    }

    func installNativeMessagingManifest(binaryPath: String, hostDirectory: URL? = nil) throws -> URL {
        let manifest = ChromeNativeMessagingManifest.observedTemplate(binaryPath: binaryPath)
        let destinationDirectory = hostDirectory ?? FileManager.default.homeDirectoryForCurrentUser
            .appending(path: "Library/Application Support/Google/Chrome/NativeMessagingHosts")

        try FileManager.default.createDirectory(
            at: destinationDirectory,
            withIntermediateDirectories: true,
            attributes: nil
        )

        let destination = destinationDirectory.appending(path: "\(manifest.name).json")
        let encoded = try JSONEncoder().encode(manifest)
        try encoded.write(to: destination)
        return destination
    }

    func openRoute(_ route: AppRoute) {
        NSWorkspace.shared.open(route.url)
    }

    func recordBrowserContext(
        title: String,
        url: String,
        selectedText: String = "",
        htmlDump: String? = nil
    ) -> BrowserContextSnapshot {
        contextStore.record(title: title, url: url, selectedText: selectedText, htmlDump: htmlDump)
    }

    func recentContextSnapshots() -> [BrowserContextSnapshot] {
        contextStore.snapshots
    }

    func pasteboardSelectionSnapshot() -> BrowserContextSnapshot? {
        let pasteboard = NSPasteboard.general
        guard let text = pasteboard.string(forType: .string), !text.trimmed.isEmpty else { return nil }
        return contextStore.record(
            title: "Pasteboard Selection",
            url: "about:pasteboard",
            selectedText: text
        )
    }

    func extensionStatusRecords() -> [ExtensionStatusRecord] {
        ChromeNativeMessagingManifest.observedExtensionIDs.map {
            ExtensionStatusRecord(
                name: $0,
                isInstalled: true,
                detail: "Observed Chrome extension origin allowed by the native messaging manifest."
            )
        }
    }
}
