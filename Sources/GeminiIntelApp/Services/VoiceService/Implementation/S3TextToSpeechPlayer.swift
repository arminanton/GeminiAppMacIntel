import AppKit
import Foundation

@MainActor
final class S3TextToSpeechPlayer {
    private let synthesizer = NSSpeechSynthesizer()

    func speak(_ text: String) {
        _ = synthesizer.startSpeaking(text)
    }

    func stop() {
        synthesizer.stopSpeaking()
    }
}
