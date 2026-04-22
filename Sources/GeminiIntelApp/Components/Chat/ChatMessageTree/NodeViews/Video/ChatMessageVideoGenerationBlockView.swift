import SwiftUI

struct ChatMessageVideoGenerationBlockView: View {
    let videos: [MediaAttachmentRecord]

    init(videos: [MediaAttachmentRecord] = [
        MediaAttachmentRecord(title: "Generated clip", subtitle: "Placeholder export", kind: .video)
    ]) {
        self.videos = videos
    }

    var body: some View {
        Card(title: "Generated videos", subtitle: "Local placeholder for observed video-generation blocks.") {
            VStack(alignment: .leading, spacing: 10) {
                ForEach(videos) { video in
                    RichVideo(record: video)
                }
            }
        }
    }
}
