import SwiftUI

struct MediaPanelView: View {
    @ObservedObject var panel: MediaPanel

    init(panel: MediaPanel = MediaPanel()) {
        self.panel = panel
    }

    var body: some View {
        Card(title: "Media panel", subtitle: "Shared attachment staging area.") {
            if panel.items.isEmpty {
                Text("No media attached yet.")
                    .foregroundStyle(.secondary)
            } else {
                ForEach(panel.items) { item in
                    HStack {
                        Image(systemName: item.kind == .video ? "film" : "photo")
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
            }
        }
    }
}
