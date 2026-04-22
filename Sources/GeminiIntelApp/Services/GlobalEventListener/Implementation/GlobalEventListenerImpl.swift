import AppKit
import Combine
import Foundation

@MainActor
final class GlobalEventListenerImpl: ObservableObject {
    @Published private(set) var lastEventDescription: String = "Idle"

    private var localMonitor: Any?
    private var globalMonitor: Any?

    func startListening() {
        stopListening()

        localMonitor = NSEvent.addLocalMonitorForEvents(matching: [.keyDown, .flagsChanged]) { [weak self] event in
            self?.record(event)
            return event
        }

        globalMonitor = NSEvent.addGlobalMonitorForEvents(matching: [.keyDown, .flagsChanged]) { [weak self] event in
            self?.record(event)
        }
    }

    func stopListening() {
        if let localMonitor {
            NSEvent.removeMonitor(localMonitor)
            self.localMonitor = nil
        }
        if let globalMonitor {
            NSEvent.removeMonitor(globalMonitor)
            self.globalMonitor = nil
        }
    }

    private func record(_ event: NSEvent) {
        lastEventDescription = "\(event.type) • keyCode \(event.keyCode)"
    }
}
