import Combine
import Foundation

@MainActor
final class MyStuffViewModelImpl: ObservableObject {
    @Published private(set) var artifacts: [ArtifactRecord] = []

    private let service: MyStuffServiceImpl

    init(service: MyStuffServiceImpl = MyStuffServiceImpl()) {
        self.service = service
        reload()
    }

    func reload() {
        artifacts = service.artifacts()
    }
}
