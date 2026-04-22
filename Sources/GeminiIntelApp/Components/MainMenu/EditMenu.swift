import AppKit

@MainActor
final class EditMenu {
    func items() -> [NSMenuItem] {
        [
            NSMenuItem(title: "Copy", action: #selector(NSText.copy(_:)), keyEquivalent: "c"),
            NSMenuItem(title: "Paste", action: #selector(NSText.paste(_:)), keyEquivalent: "v")
        ]
    }
}
