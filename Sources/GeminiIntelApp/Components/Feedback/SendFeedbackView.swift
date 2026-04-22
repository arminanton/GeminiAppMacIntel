import SwiftUI

struct SendFeedbackView: View {
    @State private var rating: Int = 5
    @State private var note: String = ""
    @State private var submitted = false

    private let service = FeedbackServiceImpl()

    var body: some View {
        Card(title: "Send feedback", subtitle: "Local clean-room feedback collector.") {
            VStack(alignment: .leading, spacing: 12) {
                Stepper("Rating: \(rating)", value: $rating, in: 1...5)
                TextEditor(text: $note)
                    .frame(height: 120)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .strokeBorder(.quaternary, lineWidth: 1)
                    )

                HStack {
                    Button("Submit") {
                        service.submit(rating: rating, text: note)
                        submitted = true
                    }
                    .buttonStyle(.borderedProminent)

                    if submitted {
                        Text("Saved locally")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
    }
}
