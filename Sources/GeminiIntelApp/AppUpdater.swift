
import Foundation

/// Replacement updater seam.
/// The observed app bundled GoogleUpdater, but a clean-room port should keep that concern isolated.
final class AppUpdater {
    private(set) var channel: String = "manual"

    func prepareForLaunch(channel: String) {
        self.channel = channel
    }

    func checkForUpdates() {
        // Intentionally left as a seam. Sparkle or a custom updater can be dropped in later.
    }
}
