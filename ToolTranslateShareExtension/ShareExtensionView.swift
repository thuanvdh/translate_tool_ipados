import SwiftUI

struct ShareExtensionView: View {
    @ObservedObject var viewModel: ShareViewModel
    let onDone: () -> Void

    var body: some View {
        NavigationStack {
            Form {
                Section("Shared Text") {
                    Text(viewModel.sharedText.isEmpty ? "No text found." : viewModel.sharedText)
                        .lineLimit(4)
                        .foregroundStyle(viewModel.sharedText.isEmpty ? .secondary : .primary)
                }

                Section("Target") {
                    Picker("Language", selection: $viewModel.selectedLanguage) {
                        ForEach(TargetLanguage.allCases) { language in
                            Text(language.displayName).tag(language)
                        }
                    }
                    .onChange(of: viewModel.selectedLanguage) { _ in
                        if !viewModel.sharedText.isEmpty {
                            viewModel.translate()
                        }
                    }
                }

                Section("Result") {
                    if viewModel.isTranslating {
                        HStack {
                            ProgressView()
                            Text(viewModel.statusMessage)
                                .foregroundStyle(.secondary)
                        }
                    } else if viewModel.translatedText.isEmpty {
                        Text(viewModel.statusMessage)
                            .foregroundStyle(.secondary)
                    } else {
                        Text(viewModel.translatedText)
                            .textSelection(.enabled)

                        Button("Copy Result") {
                            viewModel.copyResult()
                        }
                    }
                }
            }
            .navigationTitle("Tool Translate")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") {
                        onDone()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Retry") {
                        viewModel.translate()
                    }
                    .disabled(viewModel.sharedText.isEmpty || viewModel.isTranslating)
                }
            }
        }
    }
}
