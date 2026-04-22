import AppKit

@MainActor
final class ChatsMenu {
    func items(target: AnyObject?, openAction: Selector?) -> [NSMenuItem] {
        let open = NSMenuItem(title: "Open Chats", action: openAction, keyEquivalent: "1")
        open.target = target

        let recent = NSMenuItem(title: "Recent Conversations", action: nil, keyEquivalent: "")
        recent.isEnabled = false
        return [open, recent]
    }
}
