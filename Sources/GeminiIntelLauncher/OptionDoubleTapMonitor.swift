
import AppKit
import Foundation

@MainActor
final class OptionDoubleTapMonitor {
    private var localMonitor: Any?
    private var globalMonitor: Any?
    private var lastFlags: NSEvent.ModifierFlags = []
    private var lastOptionTapTime: TimeInterval = 0
    private var handler: (() -> Void)?

    func start(handler: @escaping () -> Void) {
        stop()
        self.handler = handler

        localMonitor = NSEvent.addLocalMonitorForEvents(matching: .flagsChanged) { [weak self] event in
            self?.handle(event)
            return event
        }

        globalMonitor = NSEvent.addGlobalMonitorForEvents(matching: .flagsChanged) { [weak self] event in
            self?.handle(event)
        }
    }

    func stop() {
        if let localMonitor {
            NSEvent.removeMonitor(localMonitor)
            self.localMonitor = nil
        }

        if let globalMonitor {
            NSEvent.removeMonitor(globalMonitor)
            self.globalMonitor = nil
        }

        handler = nil
    }

    private func handle(_ event: NSEvent) {
        let newFlags = event.modifierFlags.intersection(.deviceIndependentFlagsMask)
        let optionWasDown = lastFlags.contains(.option)
        let optionIsDown = newFlags.contains(.option)

        if !optionWasDown && optionIsDown {
            let now = Date().timeIntervalSinceReferenceDate
            if now - lastOptionTapTime <= GeminiAppLauncherUtils.optionDoubleTapThreshold {
                handler?()
                lastOptionTapTime = 0
            } else {
                lastOptionTapTime = now
            }
        }

        lastFlags = newFlags
    }
}
