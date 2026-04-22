import Foundation

@MainActor
final class StreamzLoggerServiceImpl {
    private let logURL = GeminiIntelPaths.logsDirectory().appending(path: "streamz.jsonl")

    func log(event name: String, metadata: [String: String] = [:]) {
        let event = [
            "timestamp": ISO8601DateFormatter().string(from: Date()),
            "event": name,
            "metadata": metadata
        ] as [String : Any]

        if let data = try? JSONSerialization.data(withJSONObject: event, options: []),
           let line = String(data: data, encoding: .utf8) {
            append(line)
        }
    }

    private func append(_ line: String) {
        let payload = (line + "\n").data(using: .utf8) ?? Data()
        if FileManager.default.fileExists(atPath: logURL.path()) {
            if let handle = try? FileHandle(forWritingTo: logURL) {
                try? handle.seekToEnd()
                try? handle.write(contentsOf: payload)
                try? handle.close()
            }
        } else {
            try? payload.write(to: logURL)
        }
    }
}
