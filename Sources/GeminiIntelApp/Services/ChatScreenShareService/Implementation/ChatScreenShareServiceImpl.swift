import Foundation

@MainActor
final class ChatScreenShareServiceImpl {
    private let screenService = ScreenServiceMac()

    func availableDisplays() -> [String] {
        screenService.screenNames()
    }

    func captureScreenshotAttachment() -> String? {
        guard let url = try? screenService.capturePrimaryDisplayPNG() else { return nil }
        return url.path()
    }
}
