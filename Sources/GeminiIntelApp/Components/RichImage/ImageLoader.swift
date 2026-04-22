import AppKit
import Foundation

@MainActor
final class ImageLoader: ObservableObject {
    @Published private(set) var image: NSImage?

    func load(localPath: String?, remoteURL: String?) {
        if let localPath, FileManager.default.fileExists(atPath: localPath) {
            image = NSImage(contentsOfFile: localPath)
            return
        }

        guard let remoteURL, let url = URL(string: remoteURL) else { return }
        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                image = NSImage(data: data)
            } catch {
                image = nil
            }
        }
    }
}
