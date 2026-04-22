
import Foundation

struct QueuedMessage: Identifiable, Codable, Hashable {
    let id: UUID
    var text: String
    var attachments: [String]

    init(id: UUID = UUID(), text: String, attachments: [String] = []) {
        self.id = id
        self.text = text
        self.attachments = attachments
    }
}
