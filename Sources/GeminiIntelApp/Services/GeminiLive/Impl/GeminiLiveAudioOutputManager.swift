import AppKit
import Foundation

@MainActor
final class GeminiLiveAudioOutputManager {
    private var selectedVoiceIdentifier: String?

    func availableVoices() -> [String] {
        NSSpeechSynthesizer.availableVoices.map { "\($0)" }
    }

    func setSelectedVoice(_ identifier: String?) {
        selectedVoiceIdentifier = identifier
    }

    func selectedVoiceName() -> String {
        selectedVoiceIdentifier ?? availableVoices().first ?? "Default Voice"
    }
}
