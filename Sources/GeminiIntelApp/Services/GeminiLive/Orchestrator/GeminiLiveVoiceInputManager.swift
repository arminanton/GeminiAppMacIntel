import Foundation

@MainActor
final class GeminiLiveVoiceInputManager {
    private let voiceInputManager = VoiceInputManager()

    func beginListening() {
        voiceInputManager.startListening()
    }

    func stopListening() {
        voiceInputManager.stopListening()
    }

    func latestTranscript() -> String {
        voiceInputManager.currentTranscript()
    }
}
