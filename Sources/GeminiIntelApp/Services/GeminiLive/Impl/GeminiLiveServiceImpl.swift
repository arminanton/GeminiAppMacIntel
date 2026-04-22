import Foundation

@MainActor
final class GeminiLiveServiceImpl {
    private let voiceService = VoiceServiceImpl()
    private let screenShareService = ChatScreenShareServiceImpl()
    private let screenCaptureManager = GeminiLiveScreenCaptureManager()
    private let voiceInputManager = GeminiLiveVoiceInputManager()
    private let audioOutputManager = GeminiLiveAudioOutputManager()

    private(set) var state = LiveSessionState()

    func startSession(shareScreen: Bool = false) -> String {
        voiceService.startRecording()
        voiceInputManager.beginListening()

        let sharedTarget = shareScreen ? screenShareService.availableDisplays().first : nil
        if shareScreen {
            screenCaptureManager.startSharingPrimaryDisplay()
        }

        state = LiveSessionState(
            isActive: true,
            microphoneEnabled: true,
            audioOutputEnabled: true,
            screenShareEnabled: shareScreen,
            selectedVoice: audioOutputManager.selectedVoiceName(),
            sharedTarget: sharedTarget,
            startedAt: Date()
        )

        return "Live session started\(sharedTarget.map { " • sharing \($0)" } ?? "")."
    }

    func stopSession() {
        voiceService.stopRecording()
        voiceInputManager.stopListening()
        screenCaptureManager.stopSharing()
        state = LiveSessionState()
    }

    func sessionSummary() -> String {
        guard state.isActive else { return "Idle" }
        return [
            "Live active",
            state.selectedVoice ?? "default voice",
            state.sharedTarget ?? "no shared target"
        ].joined(separator: " • ")
    }
}
