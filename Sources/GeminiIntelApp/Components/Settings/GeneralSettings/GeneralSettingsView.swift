
import SwiftUI

struct GeneralSettingsView: View {
    @ObservedObject var viewModel: SettingsViewModel

    init(viewModel: SettingsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        Form {
            Section("Global shortcuts") {
                ForEach(viewModel.shortcuts) { shortcut in
                    HStack {
                        Text(shortcut.name)
                        Spacer()
                        Text(shortcut.displayString)
                            .foregroundStyle(.secondary)
                    }
                }
            }

            Section("System") {
                Toggle("Open at login", isOn: $viewModel.loginItemEnabled)
                Text(viewModel.permissionsSummary)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .formStyle(.grouped)
        .padding(16)
        .frame(minWidth: 420, minHeight: 280)
    }
}
