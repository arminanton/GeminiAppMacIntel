
import Foundation

@MainActor
final class ClientFlagsServiceImpl {
    func bool(for key: String, defaultValue: Bool = false) -> Bool {
        UserDefaults.standard.object(forKey: key) as? Bool ?? defaultValue
    }
}
