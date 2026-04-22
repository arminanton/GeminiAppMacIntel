
import Foundation

@MainActor
final class ContentDownloadServiceImpl {
    func destinationFolder() -> URL {
        FileManager.default.homeDirectoryForCurrentUser.appending(path: "Downloads")
    }
}
