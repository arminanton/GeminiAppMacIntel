import Combine
import Foundation

@MainActor
final class ToolConsentStore: ObservableObject {
    @Published private(set) var records: [ToolConsentRecord]

    private let defaults: UserDefaults
    private let key = "GeminiIntel.ToolConsentStore"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults

        if let data = defaults.data(forKey: key),
           let decoded = try? JSONDecoder().decode([ToolConsentRecord].self, from: data) {
            self.records = decoded
        } else {
            self.records = ToolConsentKind.allCases.map { ToolConsentRecord(kind: $0) }
            persist()
        }
    }

    func record(for kind: ToolConsentKind) -> ToolConsentRecord {
        records.first(where: { $0.kind == kind }) ?? ToolConsentRecord(kind: kind)
    }

    func set(_ granted: Bool, for kind: ToolConsentKind, note: String = "") {
        if let index = records.firstIndex(where: { $0.kind == kind }) {
            records[index].isGranted = granted
            records[index].updatedAt = Date()
            if !note.isEmpty {
                records[index].note = note
            }
        } else {
            records.append(ToolConsentRecord(kind: kind, isGranted: granted, note: note))
        }
        persist()
    }

    func toggle(_ kind: ToolConsentKind) {
        let current = record(for: kind)
        set(!current.isGranted, for: kind)
    }

    func grantedKinds() -> [ToolConsentKind] {
        records.filter(\.isGranted).map(\.kind)
    }

    private func persist() {
        if let data = try? JSONEncoder().encode(records) {
            defaults.set(data, forKey: key)
        }
    }
}
