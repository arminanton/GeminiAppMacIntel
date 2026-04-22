import Combine
import Foundation

enum AuthSessionError: Error {
    case expired
}

@MainActor
final class AuthRefreshManager: ObservableObject {
    @Published private(set) var lastRefreshAt: Date?
    @Published private(set) var isSessionValid = true

    func invalidateSession() {
        isSessionValid = false
    }

    @discardableResult
    func refreshIfNeeded() async -> Bool {
        guard !isSessionValid else { return true }
        try? await Task.sleep(nanoseconds: 100_000_000)
        isSessionValid = true
        lastRefreshAt = Date()
        return true
    }
}
