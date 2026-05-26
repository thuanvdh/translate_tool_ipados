import Foundation
import UIKit

@MainActor
final class AppViewModel: ObservableObject {
    @Published var sourceText = ""
    @Published var translatedText = ""
    @Published var apiKey = ""
    @Published var selectedLanguage: TargetLanguage
    @Published var statusMessage = ""
    @Published var isTranslating = false

    private let keychainStore: KeychainStore

    init(
        keychainStore: KeychainStore = KeychainStore(),
        defaults: UserDefaults = .standard
    ) {
        self.keychainStore = keychainStore
        self.selectedLanguage = defaults.targetLanguage
        loadAPIKey()
    }

    func saveAPIKey() {
        do {
            try keychainStore.saveAPIKey(apiKey)
            statusMessage = "API key saved."
        } catch {
            statusMessage = error.localizedDescription
        }
    }

    func translate() {
        guard !isTranslating else { return }
        UserDefaults.standard.targetLanguage = selectedLanguage
        statusMessage = ""
        translatedText = ""
        isTranslating = true

        Task {
            defer { isTranslating = false }
            do {
                let engine = OpenAITranslationEngine(apiKeyProvider: { [keychainStore] in
                    try keychainStore.loadAPIKey()
                })
                let service = TranslationService(engine: engine)
                let result = try await service.translate(sourceText, targetLanguage: selectedLanguage)
                translatedText = result.translatedText
                statusMessage = "Translated."
            } catch {
                statusMessage = error.localizedDescription
            }
        }
    }

    func copyResult() {
        guard !translatedText.isEmpty else { return }
        UIPasteboard.general.string = translatedText
        statusMessage = "Copied."
    }

    private func loadAPIKey() {
        do {
            apiKey = try keychainStore.loadAPIKey() ?? ""
        } catch {
            statusMessage = error.localizedDescription
        }
    }
}
