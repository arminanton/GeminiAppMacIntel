import Foundation

@MainActor
final class GeminiLiveScreenCaptureManager {
    private let screenService = ScreenServiceMac()
    private(set) var activeDisplayName: String?
    private(set) var latestCapturePath: String?

    func startSharingPrimaryDisplay() {
        activeDisplayName = screenService.displays().first?.name
        latestCapturePath = try? screenService.capturePrimaryDisplayPNG().path()
    }

    func stopSharing() {
        activeDisplayName = nil
    }

    func capturePreview() -> String? {
        latestCapturePath = try? screenService.capturePrimaryDisplayPNG().path()
        return latestCapturePath
    }
}
