
import Foundation

@MainActor
final class UserServiceImpl {
    func currentUserName() -> String {
        NSFullUserName()
    }
}
