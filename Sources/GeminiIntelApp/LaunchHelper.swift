import Foundation

enum LaunchHelper {
    static let showOnLaunchFlag = "--show-on-launch"
    static let uiTestingFlag = "--ui-testing"
    static let openAppFlag = "--uitest-open-app"
    static let openMinichatFlag = "--uitest-open-minichat"
    static let skipStartupTasksFlag = "--skip-startup-tasks"
    static let prefillFlag = "--prefill-text"

    static func shouldOpenAtLaunch(arguments: [String]) -> Bool {
        arguments.contains(showOnLaunchFlag) || arguments.contains(openAppFlag) || arguments.contains(openMinichatFlag)
    }

    static func shouldOpenMinichatAtLaunch(arguments: [String]) -> Bool {
        arguments.contains(openMinichatFlag)
    }

    static func isUITesting(arguments: [String]) -> Bool {
        arguments.contains(uiTestingFlag)
    }

    static func shouldSkipStartupTasks(arguments: [String]) -> Bool {
        isUITesting(arguments: arguments) || arguments.contains(skipStartupTasksFlag)
    }

    static func shouldUseRegularActivationPolicy(arguments: [String]) -> Bool {
        isUITesting(arguments: arguments)
    }

    static func prefillText(arguments: [String]) -> String? {
        guard let index = arguments.firstIndex(of: prefillFlag),
              arguments.indices.contains(arguments.index(after: index)) else {
            return nil
        }
        return arguments[arguments.index(after: index)]
    }
}
