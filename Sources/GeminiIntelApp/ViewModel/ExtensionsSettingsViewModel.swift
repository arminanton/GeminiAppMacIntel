import Combine
import Foundation

@MainActor
final class ExtensionsSettingsViewModel: ObservableObject {
    @Published private(set) var extensionStatuses: [ExtensionStatusRecord] = []
    @Published private(set) var recentContexts: [BrowserContextSnapshot] = []

    private let browserService: BrowserServiceImpl

    init(browserService: BrowserServiceImpl = BrowserServiceImpl()) {
        self.browserService = browserService
        refresh()
    }

    func refresh() {
        extensionStatuses = browserService.extensionStatusRecords()
        recentContexts = browserService.recentContextSnapshots()
    }

    @discardableResult
    func capturePasteboardContext() -> BrowserContextSnapshot? {
        let snapshot = browserService.pasteboardSelectionSnapshot()
        refresh()
        return snapshot
    }
}
