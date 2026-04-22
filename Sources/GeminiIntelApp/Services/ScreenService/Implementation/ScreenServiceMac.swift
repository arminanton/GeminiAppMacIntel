import AppKit
import CoreGraphics
import Foundation
import ImageIO
import UniformTypeIdentifiers

@MainActor
final class ScreenServiceMac {
    struct DisplayDescriptor: Identifiable, Hashable {
        let id: String
        let name: String
        let frameDescription: String
    }

    func displays() -> [DisplayDescriptor] {
        NSScreen.screens.enumerated().map { index, screen in
            let identifier = (screen.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? NSNumber)?.stringValue ?? "\(index + 1)"
            return DisplayDescriptor(
                id: identifier,
                name: "Display \(index + 1)",
                frameDescription: NSStringFromRect(screen.frame)
            )
        }
    }

    func screenNames() -> [String] {
        displays().map { "\($0.name) • \($0.frameDescription)" }
    }

    func capturePrimaryDisplayPNG() throws -> URL {
        let outputURL = GeminiIntelPaths.capturesDirectory()
            .appending(path: "capture-\(UUID().uuidString).png")

        guard let image = CGDisplayCreateImage(CGMainDisplayID()) else {
            throw NSError(domain: "GeminiIntel.ScreenServiceMac", code: 1, userInfo: [
                NSLocalizedDescriptionKey: "Failed to capture the primary display."
            ])
        }

        guard let destination = CGImageDestinationCreateWithURL(
            outputURL as CFURL,
            UTType.png.identifier as CFString,
            1,
            nil
        ) else {
            throw NSError(domain: "GeminiIntel.ScreenServiceMac", code: 2, userInfo: [
                NSLocalizedDescriptionKey: "Failed to create an image destination."
            ])
        }

        CGImageDestinationAddImage(destination, image, nil)
        guard CGImageDestinationFinalize(destination) else {
            throw NSError(domain: "GeminiIntel.ScreenServiceMac", code: 3, userInfo: [
                NSLocalizedDescriptionKey: "Failed to write the screenshot image."
            ])
        }

        return outputURL
    }
}
