import Combine
import Foundation

@MainActor
final class MetricKitServiceImpl: ObservableObject {
    @Published private(set) var records: [MetricRecord] = []

    func record(name: String, value: Double, unit: String, metadata: [String: String] = [:]) {
        records.append(MetricRecord(name: name, value: value, unit: unit, metadata: metadata))
    }

    func persistSnapshot() {
        let url = GeminiIntelPaths.metricsDirectory().appending(path: "metrics-snapshot.json")
        if let data = try? JSONEncoder().encode(records) {
            try? data.write(to: url)
        }
    }
}
