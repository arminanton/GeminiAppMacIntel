import Combine
import Foundation

@MainActor
final class DrivePickerViewModel: ObservableObject {
    @Published private(set) var documents: [PickerItem] = []

    private let service: DrivePickerServiceImpl

    init(service: DrivePickerServiceImpl = DrivePickerServiceImpl()) {
        self.service = service
        reload()
    }

    func reload() {
        documents = service.listPlaceholderDocuments().map {
            PickerItem(title: $0, subtitle: "Drive document")
        }
    }

    func toggleSelection(id: String) {
        guard let index = documents.firstIndex(where: { $0.id == id }) else { return }
        documents[index].isSelected.toggle()
    }

    func selectedDocuments() -> [PickerItem] {
        documents.filter(\.isSelected)
    }
}
