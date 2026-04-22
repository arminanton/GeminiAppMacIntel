import Foundation

@MainActor
final class AuthErrorStreamingInterceptor {
    private let refreshManager: AuthRefreshManager

    init(refreshManager: AuthRefreshManager = AuthRefreshManager()) {
        self.refreshManager = refreshManager
    }

    func handle(error: Error) async -> Bool {
        guard case AuthSessionError.expired = error else { return false }
        return await refreshManager.refreshIfNeeded()
    }
}
