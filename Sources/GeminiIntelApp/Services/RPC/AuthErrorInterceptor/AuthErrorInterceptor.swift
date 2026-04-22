import Foundation

@MainActor
final class AuthErrorInterceptor {
    private let refreshManager: AuthRefreshManager

    init(refreshManager: AuthRefreshManager = AuthRefreshManager()) {
        self.refreshManager = refreshManager
    }

    func run<T>(_ operation: () async throws -> T) async throws -> T {
        do {
            return try await operation()
        } catch AuthSessionError.expired {
            _ = await refreshManager.refreshIfNeeded()
            return try await operation()
        }
    }
}
