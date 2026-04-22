import Combine
import Foundation

@MainActor
final class MediaPanel: ObservableObject {
    @Published private(set) var items: [MediaAttachmentRecord] = []

    func setItems(_ items: [MediaAttachmentRecord]) {
        self.items = items
    }

    func append(_ item: MediaAttachmentRecord) {
        items.append(item)
    }

    func remove(id: String) {
        items.removeAll { $0.id == id }
    }
}
