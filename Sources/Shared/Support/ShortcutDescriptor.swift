
import AppKit
import Carbon
import Foundation

public struct ShortcutDescriptor: Codable, Hashable, Identifiable, Sendable {
    public let id: String
    public var keyCode: UInt32
    public var modifierFlagsRawValue: UInt
    public var name: String

    public init(id: String, keyCode: UInt32, modifierFlags: NSEvent.ModifierFlags, name: String) {
        self.id = id
        self.keyCode = keyCode
        self.modifierFlagsRawValue = modifierFlags.rawValue
        self.name = name
    }

    public var modifierFlags: NSEvent.ModifierFlags {
        get { NSEvent.ModifierFlags(rawValue: modifierFlagsRawValue) }
        set { modifierFlagsRawValue = newValue.rawValue }
    }

    public var displayString: String {
        var parts: [String] = []

        if modifierFlags.contains(.control) { parts.append("⌃") }
        if modifierFlags.contains(.option) { parts.append("⌥") }
        if modifierFlags.contains(.shift) { parts.append("⇧") }
        if modifierFlags.contains(.command) { parts.append("⌘") }

        parts.append(Self.keyLabel(for: keyCode))
        return parts.joined()
    }

    public var carbonModifiers: UInt32 {
        var output: UInt32 = 0
        if modifierFlags.contains(.command) { output |= UInt32(cmdKey) }
        if modifierFlags.contains(.option) { output |= UInt32(optionKey) }
        if modifierFlags.contains(.control) { output |= UInt32(controlKey) }
        if modifierFlags.contains(.shift) { output |= UInt32(shiftKey) }
        return output
    }

    public static let openApp = ShortcutDescriptor(
        id: "openApp",
        keyCode: 49,
        modifierFlags: [.option],
        name: "Open app"
    )

    public static let openMinichat = ShortcutDescriptor(
        id: "openMinichat",
        keyCode: 49,
        modifierFlags: [.option, .shift],
        name: "Open minichat"
    )

    public static let openAppWithScreenshot = ShortcutDescriptor(
        id: "openAppWithScreenshot",
        keyCode: 49,
        modifierFlags: [.option, .command],
        name: "Open app with screenshot"
    )

    public static let defaults: [ShortcutDescriptor] = [
        .openApp,
        .openMinichat,
        .openAppWithScreenshot,
    ]

    private static func keyLabel(for keyCode: UInt32) -> String {
        switch keyCode {
        case 36: return "↩"
        case 48: return "⇥"
        case 49: return "Space"
        case 51: return "⌫"
        case 53: return "⎋"
        default: return String(keyCode)
        }
    }
}
