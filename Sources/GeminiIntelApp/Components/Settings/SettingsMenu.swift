import AppKit

@MainActor
final class SettingsMenu {
    func items(target: AnyObject?, openAction: Selector?) -> [NSMenuItem] {
        let item = NSMenuItem(title: "Settings", action: openAction, keyEquivalent: ",")
        item.target = target
        return [item]
    }
}
