import Combine
import Foundation

@MainActor
final class S3SpeechRecognizerClient: ObservableObject {
    @Published private(set) var transcript: String = ""
    @Published private(set) var isListening = false

    func start() {
        isListening = true
        transcript = ""
    }

    func stop() {
        isListening = false
    }

    func appendRecognizedText(_ text: String) {
        transcript = [transcript, text].filter { !$0.isEmpty }.joined(separator: transcript.isEmpty ? "" : " ")
    }
}
