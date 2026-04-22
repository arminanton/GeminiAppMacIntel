import AppKit
import ApplicationServices
import Foundation

@MainActor
final class AccessibilityServiceImpl {
    func isTrusted() -> Bool {
        AXIsProcessTrusted()
    }

    @discardableResult
    func requestTrustPrompt() -> Bool {
        let options = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary
        return AXIsProcessTrustedWithOptions(options)
    }

    func focusedElementSnapshot() -> AccessibilityElementSnapshot? {
        guard let app = NSWorkspace.shared.frontmostApplication else { return nil }

        let appElement = AXUIElementCreateApplication(app.processIdentifier)
        var focusedObject: AnyObject?
        let result = AXUIElementCopyAttributeValue(
            appElement,
            kAXFocusedUIElementAttribute as CFString,
            &focusedObject
        )

        guard result == .success, let focused = focusedObject else {
            return AccessibilityElementSnapshot(
                applicationName: app.localizedName ?? "Unknown App",
                role: "unknown",
                title: "",
                value: "",
                frameDescription: "Unavailable"
            )
        }

        guard let axElement = focused as? AXUIElement else { return nil }
        let element = AccessibilityUIElementImpl(element: axElement, applicationName: app.localizedName ?? "Unknown App")
        return element.snapshot()
    }

    func focusedElementDescription() -> String {
        guard let snapshot = focusedElementSnapshot() else {
            return "No focused accessibility element available."
        }

        let titlePart = snapshot.title.isEmpty ? "untitled" : snapshot.title
        let valuePart = snapshot.value.isEmpty ? "no value" : snapshot.value
        return "\(snapshot.applicationName) • \(snapshot.role) • \(titlePart) • \(valuePart)"
    }
}
