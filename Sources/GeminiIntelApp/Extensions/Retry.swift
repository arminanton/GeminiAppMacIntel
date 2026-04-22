
import Foundation

enum Retry {
    static func run<T>(
        attempts: Int,
        operation: () async throws -> T
    ) async throws -> T {
        precondition(attempts > 0, "attempts must be positive")

        var lastError: Error?
        for _ in 0..<attempts {
            do {
                return try await operation()
            } catch {
                lastError = error
            }
        }

        throw lastError ?? CancellationError()
    }
}
