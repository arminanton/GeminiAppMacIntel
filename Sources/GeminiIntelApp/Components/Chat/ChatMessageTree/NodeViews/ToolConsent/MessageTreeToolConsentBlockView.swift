import SwiftUI

struct MessageTreeToolConsentBlockView: View {
    @StateObject private var consentStore = ToolConsentStore()

    var body: some View {
        Card(title: "Tool consents", subtitle: "Observed consent surfaces mirrored as local toggles.") {
            VStack(alignment: .leading, spacing: 8) {
                ForEach(consentStore.records) { record in
                    Toggle(isOn: Binding(
                        get: { record.isGranted },
                        set: { consentStore.set($0, for: record.kind) }
                    )) {
                        VStack(alignment: .leading) {
                            Text(record.kind.title)
                            Text(record.kind.detail)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
        }
    }
}
