import Foundation

@MainActor
final class GeneratedVideoServiceImpl {
    func createPlaceholderVideo(title: String) -> MediaAttachmentRecord {
        let outputURL = GeminiIntelPaths.artifactsDirectory().appending(path: "\(UUID().uuidString).mp4")
        if !FileManager.default.fileExists(atPath: outputURL.path()) {
            try? Data().write(to: outputURL)
        }
        return MediaAttachmentRecord(
            title: title,
            subtitle: "Generated video placeholder",
            kind: .video,
            localPath: outputURL.path()
        )
    }
}
