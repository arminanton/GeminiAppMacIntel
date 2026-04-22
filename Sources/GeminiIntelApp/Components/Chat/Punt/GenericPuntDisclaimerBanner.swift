import Foundation

final class GenericPuntDisclaimerBanner {
    func message(reason: String? = nil) -> String {
        if let reason, !reason.isEmpty {
            return "Local fallback active: \(reason)"
        }
        return "Local fallback active until the surrounding feature is fully ported."
    }
}
