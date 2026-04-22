import SwiftUI

struct ModelSelectorView: View {
    @Binding private var selectedModel: String

    init(selectedModel: Binding<String>) {
        self._selectedModel = selectedModel
    }

    init() {
        self._selectedModel = .constant(AppModelPreset.fast.rawValue)
    }

    var body: some View {
        Picker("Model", selection: $selectedModel) {
            ForEach(AppModelPreset.allCases) { preset in
                Text(preset.rawValue).tag(preset.rawValue)
            }
        }
        .pickerStyle(.segmented)
        .frame(width: 320)
    }
}
