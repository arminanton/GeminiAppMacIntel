
import AppKit
import Foundation

@MainActor
final class LinkActionServiceImpl {
    func open(_ string: String) {
        guard let url = URL(string: string) else { return }
        NSWorkspace.shared.open(url)
    }
}
