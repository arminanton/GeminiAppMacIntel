
import Foundation

@MainActor
final class MyStuffServiceImpl {
    func artifacts() -> [ArtifactRecord] {
        [
            ArtifactRecord(id: UUID().uuidString, type: "code", title: "Blueprint zip"),
            ArtifactRecord(id: UUID().uuidString, type: "deep_research", title: "Reverse engineering notes"),
        ]
    }
}
