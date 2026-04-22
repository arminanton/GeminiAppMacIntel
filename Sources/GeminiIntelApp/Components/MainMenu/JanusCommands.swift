import AppKit

@MainActor
final class JanusCommands {
    static let routeCommands: [(String, AppRoute)] = [
        ("Home", .home),
        ("Extensions", .extensions),
        ("Updates", .updates),
        ("Saved Info", .savedInfo)
    ]

    func menuItems(target: AnyObject?, action: Selector?) -> [NSMenuItem] {
        Self.routeCommands.map { title, route in
            let item = NSMenuItem(title: title, action: action, keyEquivalent: "")
            item.target = target
            item.representedObject = route.path
            return item
        }
    }
}
