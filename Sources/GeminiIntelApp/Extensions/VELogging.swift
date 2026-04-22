
import Foundation
import OSLog

enum VELogging {
    static func log(_ message: String) {
        LoggerConfigurator.logger.debug("\(message, privacy: .public)")
    }
}
