
import Combine
import Foundation

@MainActor
final class AppState: ObservableObject {
    @Published var currentRoute: AppRoute = .home
    @Published var pendingPrefillText: String?
    @Published var pendingPrefillAttachments: [String] = []
    @Published var isTemporaryChatEnabled = false
    @Published var lastLauncherEvent: String = ""
    @Published var selectedModel: String = "Fast"
}
