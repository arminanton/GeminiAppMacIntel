import Combine
import Foundation

@MainActor
final class VoiceInputManager: ObservableObject {
    @Published private(set) var transcript: String = ""
    @Published private(set) var isListening = false

    private let recognizer = S3SpeechRecognizerClient()
    private var cancellables: Set<AnyCancellable> = []

    init() {
        recognizer.$transcript
            .receive(on: DispatchQueue.main)
            .assign(to: &self.$transcript)
    }

    func startListening() {
        isListening = true
        recognizer.start()
    }

    func stopListening() {
        isListening = false
        recognizer.stop()
    }

    func seedTranscript(_ text: String) {
        recognizer.appendRecognizedText(text)
    }

    func currentTranscript() -> String {
        transcript
    }
}
