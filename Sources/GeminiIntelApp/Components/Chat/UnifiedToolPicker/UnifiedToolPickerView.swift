import SwiftUI

struct UnifiedToolPickerView: View {
    @StateObject private var consentStore = ToolConsentStore()

    var body: some View {
        Card(title: "Tools", subtitle: "Unified surface for the observed picker categories.") {
            LazyVStack(alignment: .leading, spacing: 10) {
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
