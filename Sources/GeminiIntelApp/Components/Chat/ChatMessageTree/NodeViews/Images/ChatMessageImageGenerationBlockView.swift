import SwiftUI

struct ChatMessageImageGenerationBlockView: View {
    let images: [MediaAttachmentRecord]

    init(images: [MediaAttachmentRecord] = [
        MediaAttachmentRecord(title: "Generated image", subtitle: "Local preview", kind: .image)
    ]) {
        self.images = images
    }

    var body: some View {
        Card(title: "Generated images", subtitle: "Clean-room approximation of Gemini image blocks.") {
            ScrollView(.horizontal) {
                HStack(alignment: .top, spacing: 12) {
                    ForEach(images) { image in
                        RichImage(record: image)
                            .frame(width: 220)
                    }
                }
            }
        }
    }
}
