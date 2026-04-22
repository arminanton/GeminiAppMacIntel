import AppKit
import Combine
import Foundation

@MainActor
final class ResponseActionsViewModel: ObservableObject {
    @Published var lastActionNote: String = "Ready"

    private let downloader: ContentDownloadServiceImpl

    init(downloader: ContentDownloadServiceImpl = ContentDownloadServiceImpl()) {
        self.downloader = downloader
    }

    func copyToPasteboard(_ text: String) {
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(text, forType: .string)
        lastActionNote = "Copied response"
    }

    func export(text: String, suggestedName: String = "gemini-response.txt") {
        let destination = downloader.destinationFolder().appending(path: suggestedName)
        try? text.data(using: .utf8)?.write(to: destination)
        lastActionNote = "Exported to \(destination.lastPathComponent)"
    }

    func shareURL(for conversationID: String) -> URL? {
        let url = AppRoute.baseURL.appending(path: "share/\(conversationID)")
        lastActionNote = "Created share URL"
        return url
    }
}
