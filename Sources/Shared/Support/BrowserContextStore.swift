import Combine
import Foundation

@MainActor
final class BrowserContextStore: ObservableObject {
    @Published private(set) var snapshots: [BrowserContextSnapshot] = []

    private let storageURL: URL

    init(storageURL: URL? = nil) {
        self.storageURL = storageURL ?? GeminiIntelPaths.browserContextDirectory().appending(path: "snapshots.json")
        load()
    }

    func record(
        title: String,
        url: String,
        selectedText: String = "",
        htmlDump: String? = nil
    ) -> BrowserContextSnapshot {
        let htmlDumpPath: String?
        if let htmlDump, !htmlDump.isEmpty {
            let dumpURL = storageURL.deletingLastPathComponent()
                .appending(path: "\(UUID().uuidString).html")
            if let data = htmlDump.data(using: .utf8) {
                try? data.write(to: dumpURL)
            }
            htmlDumpPath = dumpURL.path()
        } else {
            htmlDumpPath = nil
        }

        let snapshot = BrowserContextSnapshot(
            title: title,
            url: url,
            selectedText: selectedText,
            htmlDumpPath: htmlDumpPath
        )
        snapshots.insert(snapshot, at: 0)
        persist()
        return snapshot
    }

    func clear() {
        snapshots.removeAll()
        persist()
    }

    private func load() {
        guard let data = try? Data(contentsOf: storageURL),
              let decoded = try? JSONDecoder().decode([BrowserContextSnapshot].self, from: data) else {
            snapshots = []
            return
        }
        snapshots = decoded
    }

    private func persist() {
        guard let data = try? JSONEncoder().encode(snapshots) else { return }
        try? FileManager.default.createDirectory(
            at: storageURL.deletingLastPathComponent(),
            withIntermediateDirectories: true,
            attributes: nil
        )
        try? data.write(to: storageURL)
    }
}
