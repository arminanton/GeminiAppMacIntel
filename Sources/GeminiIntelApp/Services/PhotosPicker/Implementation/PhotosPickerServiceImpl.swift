
import Foundation

@MainActor
final class PhotosPickerServiceImpl {
    func listPlaceholderPhotos() -> [String] {
        ["Screenshot 1", "Screenshot 2", "Window Capture"]
    }
}
