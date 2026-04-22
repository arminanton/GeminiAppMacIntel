import AppKit
import SwiftUI

struct ShortcutRecorderView: View {
    @State private var isRecording = false
    @State private var recordedValue: String
    @State private var monitor: Any?

    let shortcut: ShortcutDescriptor

    init(shortcut: ShortcutDescriptor) {
        self.shortcut = shortcut
        _recordedValue = State(initialValue: shortcut.displayString)
    }

    var body: some View {
        HStack {
            Text(shortcut.name)
            Spacer()
            Button(isRecording ? "Type shortcut…" : recordedValue) {
                toggleRecording()
            }
            .buttonStyle(.bordered)
        }
        .padding(.vertical, 4)
        .onDisappear {
            stopRecording()
        }
    }

    private func toggleRecording() {
        isRecording ? stopRecording() : startRecording()
    }

    private func startRecording() {
        isRecording = true
        monitor = NSEvent.addLocalMonitorForEvents(matching: [.keyDown]) { event in
            let descriptor = ShortcutDescriptor(
                id: self.shortcut.id,
                keyCode: UInt32(event.keyCode),
                modifierFlags: event.modifierFlags.intersection(.deviceIndependentFlagsMask),
                name: self.shortcut.name
            )
            self.recordedValue = descriptor.displayString
            self.stopRecording()
            return nil
        }
    }

    private func stopRecording() {
        isRecording = false
        if let monitor {
            NSEvent.removeMonitor(monitor)
            self.monitor = nil
        }
    }
}
