import SwiftUI

struct ChatContentView: View {
    @ObservedObject var viewModel: ChatViewModel
    let compactMode: Bool

    init(viewModel: ChatViewModel, compactMode: Bool) {
        self.viewModel = viewModel
        self.compactMode = compactMode
    }

    var body: some View {
        VStack(spacing: 0) {
            header
            Divider()
            HStack(spacing: 0) {
                if !compactMode {
                    sidebar
                    Divider()
                }

                content
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .accessibilityIdentifier(compactMode ? "view.minichat.root" : "view.omnichat.root")
    }

    private var header: some View {
        HStack {
            Text(compactMode ? "Gemini Mini" : "GeminiIntel")
                .font(.headline)
                .accessibilityIdentifier(compactMode ? "label.header.minichat" : "label.header.omnichat")

            Spacer()

            Toggle("Temporary", isOn: $viewModel.isTemporaryChat)
                .toggleStyle(.switch)
                .labelsHidden()
                .accessibilityIdentifier("toggle.temporaryChat")

            Picker("Model", selection: $viewModel.selectedModel) {
                Text("Fast").tag("Fast")
                Text("Pro").tag("Pro")
                Text("Thinking").tag("Thinking")
            }
            .pickerStyle(.segmented)
            .frame(width: compactMode ? 220 : 300)
            .accessibilityIdentifier("picker.model")
        }
        .padding(12)
    }

    private var sidebar: some View {
        List(viewModel.conversations) { conversation in
            Button(conversation.title) {
                viewModel.loadConversation(conversation)
            }
            .buttonStyle(.plain)
        }
        .frame(minWidth: 220, idealWidth: 260)
        .accessibilityIdentifier("list.sidebarConversations")
    }

    private var content: some View {
        VStack(spacing: 0) {
            WebView(route: $viewModel.currentRoute) { height in
                viewModel.webContentHeight = height
            }
            .frame(maxWidth: .infinity, minHeight: max(320, viewModel.webContentHeight), maxHeight: .infinity)

            Divider()

            if !viewModel.messages.isEmpty {
                List(viewModel.messages) { message in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(message.role.rawValue.capitalized)
                            .font(.caption)
                            .foregroundStyle(.secondary)

                        Text(message.text)
                            .textSelection(.enabled)
                    }
                    .padding(.vertical, 4)
                }
                .frame(height: compactMode ? 140 : 220)
                .accessibilityIdentifier("list.messages")
            }

            Divider()

            VStack(alignment: .leading, spacing: 8) {
                if !viewModel.attachments.isEmpty {
                    Text("Attachments: \(viewModel.attachments.joined(separator: ", "))")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .accessibilityIdentifier("label.attachments")
                }

                HStack(alignment: .bottom, spacing: 8) {
                    TextEditor(text: $viewModel.inputText)
                        .frame(height: compactMode ? 64 : 92)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .strokeBorder(.quaternary, lineWidth: 1)
                        )
                        .accessibilityIdentifier("input.chat")

                    Button("Send") {
                        viewModel.send()
                    }
                    .keyboardShortcut(.return, modifiers: [.command])
                    .disabled(viewModel.inputText.trimmed.isEmpty || viewModel.isSending)
                    .accessibilityIdentifier("button.send")
                }
            }
            .padding(12)
        }
    }
}
