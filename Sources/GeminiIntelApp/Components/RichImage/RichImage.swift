import AppKit
import SwiftUI

struct RichImage: View {
    let record: MediaAttachmentRecord
    @StateObject private var loader = ImageLoader()

    init(record: MediaAttachmentRecord) {
        self.record = record
    }

    var body: some View {
        Card(title: record.title, subtitle: record.subtitle) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(.tertiary)
                    .frame(height: 140)

                if let image = loader.image {
                    Image(nsImage: image)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity, maxHeight: 140)
                } else {
                    VStack {
                        Image(systemName: "photo")
                        Text(record.localPath ?? record.remoteURL ?? "No preview yet")
                            .font(.caption)
                            .multilineTextAlignment(.center)
                    }
                    .foregroundStyle(.secondary)
                }
            }
        }
        .onAppear {
            loader.load(localPath: record.localPath, remoteURL: record.remoteURL)
        }
    }
}
