import AppKit
import SwiftUI

struct RichVideo: View {
    let record: MediaAttachmentRecord

    init(record: MediaAttachmentRecord) {
        self.record = record
    }

    var body: some View {
        Card(title: record.title, subtitle: record.subtitle.isEmpty ? "Video artifact" : record.subtitle) {
            HStack {
                Image(systemName: "film")
                Text(record.localPath ?? record.remoteURL ?? "No export path yet")
                    .font(.caption)
                    .lineLimit(2)
                Spacer()
                Button("Open") {
                    openVideo()
                }
                .buttonStyle(.bordered)
            }
        }
    }

    private func openVideo() {
        if let localPath = record.localPath {
            NSWorkspace.shared.open(URL(fileURLWithPath: localPath))
        } else if let remoteURL = record.remoteURL, let url = URL(string: remoteURL) {
            NSWorkspace.shared.open(url)
        }
    }
}
