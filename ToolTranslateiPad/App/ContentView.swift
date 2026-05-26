import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = AppViewModel()
    @FocusState private var textIsFocused: Bool

    var body: some View {
        NavigationStack {
            Form {
                Section("Text") {
                    TextEditor(text: $viewModel.sourceText)
                        .focused($textIsFocused)
                        .frame(minHeight: 180)
                        .overlay(alignment: .topLeading) {
                            if viewModel.sourceText.isEmpty {
                                Text("Paste or type text to translate")
                                    .foregroundStyle(.secondary)
                                    .padding(.top, 8)
                                    .padding(.leading, 5)
                                    .allowsHitTesting(false)
                            }
                        }

                    Picker("Target", selection: $viewModel.selectedLanguage) {
                        ForEach(TargetLanguage.allCases) { language in
                            Text(language.displayName).tag(language)
                        }
                    }

                    Button {
                        textIsFocused = false
                        viewModel.translate()
                    } label: {
                        if viewModel.isTranslating {
                            ProgressView()
                        } else {
                            Text("Translate")
                        }
                    }
                    .disabled(viewModel.isTranslating)
                }

                Section("Result") {
                    if viewModel.translatedText.isEmpty {
                        Text("Translation will appear here.")
                            .foregroundStyle(.secondary)
                    } else {
                        Text(viewModel.translatedText)
                            .textSelection(.enabled)

                        Button("Copy Result") {
                            viewModel.copyResult()
                        }
                    }
                }

                Section("Settings") {
                    SecureField("OpenAI API key", text: $viewModel.apiKey)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()

                    Button("Save API Key") {
                        viewModel.saveAPIKey()
                    }

                    Text("Privacy: text is sent to OpenAI only when you request translation. This app does not store translation history or cache translated text.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }

                if !viewModel.statusMessage.isEmpty {
                    Section {
                        Text(viewModel.statusMessage)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Tool Translate")
        }
    }
}
