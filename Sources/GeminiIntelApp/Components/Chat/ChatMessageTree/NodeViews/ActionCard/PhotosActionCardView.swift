import SwiftUI

struct PhotosActionCardView: View {
    let items: [PickerItem]
    let onImport: ([PickerItem]) -> Void

    init(
        items: [PickerItem] = [
            PickerItem(title: "Screenshot 1", subtitle: "Recent import"),
            PickerItem(title: "Window Capture", subtitle: "Pending share")
        ],
        onImport: @escaping ([PickerItem]) -> Void = { _ in }
    ) {
        self.items = items
        self.onImport = onImport
    }

    var body: some View {
        Card(title: "Photos", subtitle: "Attach recent images into the current conversation.") {
            VStack(alignment: .leading, spacing: 8) {
                ForEach(items) { item in
                    HStack {
                        Image(systemName: "photo")
                        VStack(alignment: .leading) {
                            Text(item.title)
                            if !item.subtitle.isEmpty {
                                Text(item.subtitle)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        Spacer()
                    }
                }

                Button("Import Selected") {
                    onImport(items)
                }
                .buttonStyle(.borderedProminent)
            }
        }
    }
}
