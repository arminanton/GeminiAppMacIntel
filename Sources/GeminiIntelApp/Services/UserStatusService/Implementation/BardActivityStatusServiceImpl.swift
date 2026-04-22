import Foundation

@MainActor
final class BardActivityStatusServiceImpl {
    private let userStatusService = UserStatusServiceImpl()

    func activityDescription() -> String {
        "Bard/Gemini status • \(userStatusService.statusDescription())"
    }
}
