import Combine
import Foundation

@MainActor
final class AccessibilityObservationImpl: ObservableObject {
    @Published private(set) var latestSnapshot: AccessibilityElementSnapshot?

    private let service: AccessibilityServiceImpl
    private var timer: Timer?

    init(service: AccessibilityServiceImpl = AccessibilityServiceImpl()) {
        self.service = service
    }

    func startPolling(interval: TimeInterval = 1.0) {
        stopPolling()
        latestSnapshot = service.focusedElementSnapshot()
        timer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { [weak self] _ in
            self?.latestSnapshot = self?.service.focusedElementSnapshot()
        }
    }

    func stopPolling() {
        timer?.invalidate()
        timer = nil
    }
}
