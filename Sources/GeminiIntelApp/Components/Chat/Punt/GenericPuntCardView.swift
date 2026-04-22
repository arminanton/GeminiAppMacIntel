import SwiftUI

struct GenericPuntCardView: View {
    let title: String
    let message: String

    init(
        title: String = "Something needs your attention",
        message: String = "The clean-room replacement hit a boundary and is surfacing a local fallback."
    ) {
        self.title = title
        self.message = message
    }

    var body: some View {
        Card(title: title, subtitle: message) {
            HStack {
                Image(systemName: "exclamationmark.triangle")
                Text(GenericPuntDisclaimerBanner().message())
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
