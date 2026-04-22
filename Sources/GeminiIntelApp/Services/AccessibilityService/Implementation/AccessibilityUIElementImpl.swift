import ApplicationServices
import Foundation

final class AccessibilityUIElementImpl {
    private let element: AXUIElement
    private let applicationName: String

    init(element: AXUIElement, applicationName: String) {
        self.element = element
        self.applicationName = applicationName
    }

    func snapshot() -> AccessibilityElementSnapshot {
        AccessibilityElementSnapshot(
            applicationName: applicationName,
            role: stringAttribute(kAXRoleAttribute),
            title: stringAttribute(kAXTitleAttribute),
            value: stringAttribute(kAXValueAttribute),
            frameDescription: frameDescription()
        )
    }

    private func stringAttribute(_ attribute: CFString) -> String {
        var value: AnyObject?
        let result = AXUIElementCopyAttributeValue(element, attribute, &value)
        guard result == .success else { return "" }
        if let string = value as? String {
            return string
        }
        return String(describing: value ?? "")
    }

    private func frameDescription() -> String {
        var positionObject: AnyObject?
        var sizeObject: AnyObject?

        let hasPosition = AXUIElementCopyAttributeValue(element, kAXPositionAttribute as CFString, &positionObject) == .success
        let hasSize = AXUIElementCopyAttributeValue(element, kAXSizeAttribute as CFString, &sizeObject) == .success

        guard hasPosition, hasSize,
              let positionValue = positionObject as? AXValue,
              let sizeValue = sizeObject as? AXValue else {
            return "Unavailable"
        }

        var point = CGPoint.zero
        var size = CGSize.zero
        guard AXValueGetValue(positionValue, .cgPoint, &point),
              AXValueGetValue(sizeValue, .cgSize, &size) else {
            return "Unavailable"
        }

        return "x:\(Int(point.x)) y:\(Int(point.y)) w:\(Int(size.width)) h:\(Int(size.height))"
    }
}
