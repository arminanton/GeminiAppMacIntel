import SwiftUI

struct PhotosPickerView: View {
    @StateObject private var viewModel: PhotosPickerViewModel

    init(viewModel: PhotosPickerViewModel = PhotosPickerViewModel()) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    private let columns = [GridItem(.adaptive(minimum: 140), spacing: 12)]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(viewModel.photos) { item in
                    Button {
                        viewModel.toggleSelection(id: item.id)
                    } label: {
                        Card(title: item.title, subtitle: item.subtitle) {
                            HStack {
                                Image(systemName: item.isSelected ? "checkmark.circle.fill" : "photo")
                                Spacer()
                            }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
        }
    }
}
