
import Foundation

@MainActor
final class VoiceServiceImpl {
    private(set) var isRecording = false

    func startRecording() {
        isRecording = true
    }

    func stopRecording() {
        isRecording = false
    }
}
