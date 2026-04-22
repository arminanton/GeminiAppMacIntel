import Combine
import Foundation

@MainActor
final class PhotosPickerViewModel: ObservableObject {
    @Published private(set) var photos: [PickerItem] = []

    private let service: PhotosPickerServiceImpl

    init(service: PhotosPickerServiceImpl = PhotosPickerServiceImpl()) {
        self.service = service
        reload()
    }

    func reload() {
        photos = service.listPlaceholderPhotos().map {
            PickerItem(title: $0, subtitle: "Photo library item")
        }
    }

    func toggleSelection(id: String) {
        guard let index = photos.firstIndex(where: { $0.id == id }) else { return }
        photos[index].isSelected.toggle()
    }

    func selectedPhotos() -> [PickerItem] {
        photos.filter(\.isSelected)
    }
}
