
import Foundation

actor ChatSession {
    let sessionID: String

    init(sessionID: String = UUID().uuidString) {
        self.sessionID = sessionID
    }
}
