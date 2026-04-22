
import Combine
import Foundation

@MainActor
final class ChatInputViewModel: ObservableObject {
    @Published var draft: String = ""
    @Published var attachments: [String] = []

    func reset() {
        draft = ""
        attachments = []
    }
}
