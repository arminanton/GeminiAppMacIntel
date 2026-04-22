import AVFoundation
import ApplicationServices
import Foundation

@MainActor
final class PermissionsServiceImpl {
    func accessibilityTrusted(prompt: Bool = false) -> Bool {
        let options = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: prompt] as CFDictionary
        return AXIsProcessTrustedWithOptions(options)
    }

    func screenCaptureGranted(prompt: Bool = false) -> Bool {
        if prompt {
            return CGRequestScreenCaptureAccess()
        }
        return CGPreflightScreenCaptureAccess()
    }

    func microphoneGranted() -> Bool {
        AVCaptureDevice.authorizationStatus(for: .audio) == .authorized
    }

    func cameraGranted() -> Bool {
        AVCaptureDevice.authorizationStatus(for: .video) == .authorized
    }

    func currentSummary() -> String {
        let ax = accessibilityTrusted(prompt: false) ? "AX:on" : "AX:off"
        let screen = screenCaptureGranted(prompt: false) ? "Screen:on" : "Screen:off"
        let mic = microphoneGranted() ? "Mic:on" : "Mic:off"
        let camera = cameraGranted() ? "Camera:on" : "Camera:off"
        return [ax, screen, mic, camera].joined(separator: " • ")
    }
}
