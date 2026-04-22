import Combine
import Foundation

@MainActor
final class NotebookLMPickerViewModel: ObservableObject {
    @Published private(set) var notebooks: [PickerItem] = []

    private let service: NotebookLMServiceImpl

    init(service: NotebookLMServiceImpl = NotebookLMServiceImpl()) {
        self.service = service
        reload()
    }

    func reload() {
        notebooks = service.notebooks().map {
            PickerItem(id: $0.id, title: $0.title, subtitle: "Notebook")
        }
    }

    func selectedNotebook() -> PickerItem? {
        notebooks.first(where: \.isSelected)
    }

    func toggleSelection(id: String) {
        for index in notebooks.indices {
            notebooks[index].isSelected = notebooks[index].id == id ? !notebooks[index].isSelected : false
        }
    }
}
