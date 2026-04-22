import Foundation

public enum GeminiIntelPaths {
    @discardableResult
    private static func ensureDirectory(_ url: URL) -> URL {
        try? FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
        return url
    }

    public static func applicationSupportDirectory() -> URL {
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
            ?? FileManager.default.homeDirectoryForCurrentUser.appending(path: "Library/Application Support")
        return ensureDirectory(base.appending(path: "GeminiIntel", directoryHint: .isDirectory))
    }

    public static func cachesDirectory() -> URL {
        let base = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first
            ?? FileManager.default.homeDirectoryForCurrentUser.appending(path: "Library/Caches")
        return ensureDirectory(base.appending(path: "GeminiIntel", directoryHint: .isDirectory))
    }

    public static func artifactsDirectory() -> URL {
        ensureDirectory(applicationSupportDirectory().appending(path: "Artifacts", directoryHint: .isDirectory))
    }

    public static func capturesDirectory() -> URL {
        ensureDirectory(applicationSupportDirectory().appending(path: "Captures", directoryHint: .isDirectory))
    }

    public static func browserContextDirectory() -> URL {
        ensureDirectory(applicationSupportDirectory().appending(path: "BrowserContext", directoryHint: .isDirectory))
    }

    public static func logsDirectory() -> URL {
        ensureDirectory(applicationSupportDirectory().appending(path: "Logs", directoryHint: .isDirectory))
    }

    public static func metricsDirectory() -> URL {
        ensureDirectory(applicationSupportDirectory().appending(path: "Metrics", directoryHint: .isDirectory))
    }
}
