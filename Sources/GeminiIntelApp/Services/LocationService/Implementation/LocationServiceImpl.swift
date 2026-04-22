import Foundation

@MainActor
final class LocationServiceImpl {
    func localeSummary() -> String {
        let locale = Locale.current.identifier
        let timeZone = TimeZone.current.identifier
        return "Locale \(locale) • Time Zone \(timeZone)"
    }
}
