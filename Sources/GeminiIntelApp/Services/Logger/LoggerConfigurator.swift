
import OSLog

enum LoggerConfigurator {
    static private(set) var logger = Logger(subsystem: "com.example.GeminiIntel", category: "App")

    static func configure(subsystem: String) {
        logger = Logger(subsystem: subsystem, category: "App")
        logger.notice("GeminiIntel logging configured")
    }
}
