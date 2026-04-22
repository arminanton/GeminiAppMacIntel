import AppKit
import Foundation

@MainActor
final class AppLifecycleServiceImpl {
    private var observers: [NSObjectProtocol] = []
    private(set) var launchedAt = Date()
    private(set) var lastActiveAt: Date?
    private(set) var lastInactiveAt: Date?

    func start() {
        launchedAt = Date()
        let center = NotificationCenter.default

        observers.append(
            center.addObserver(forName: NSApplication.didBecomeActiveNotification, object: nil, queue: .main) { [weak self] _ in
                self?.lastActiveAt = Date()
            }
        )

        observers.append(
            center.addObserver(forName: NSApplication.didResignActiveNotification, object: nil, queue: .main) { [weak self] _ in
                self?.lastInactiveAt = Date()
            }
        )
    }

    func stop() {
        observers.forEach(NotificationCenter.default.removeObserver)
        observers.removeAll()
    }

    func statusDescription() -> String {
        let formatter = ISO8601DateFormatter()
        let launch = formatter.string(from: launchedAt)
        let active = lastActiveAt.map { formatter.string(from: $0) } ?? "never"
        let inactive = lastInactiveAt.map { formatter.string(from: $0) } ?? "never"
        return "Launch: \(launch) • Active: \(active) • Inactive: \(inactive)"
    }
}
