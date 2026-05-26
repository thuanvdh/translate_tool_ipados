import Foundation
import UIKit

@MainActor
final class ShareViewModel: ObservableObject {
    @Published var sharedText = ""
    @Published var translatedText = ""
    @Published var statusMessage = "Loading shared text..."
    @Published var selectedLanguage: TargetLanguage
    @Published var isTranslating = false

    private let keychainStore: KeychainStore

    init(
        keychainStore: KeychainStore = KeychainStore(),
        defaults: UserDefaults = .standard
    ) {
        self.keychainStore = keychainStore
        self.selectedLanguage = defaults.targetLanguage
    }

    func configure(sharedText: String) {
        self.sharedText = sharedText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !self.sharedText.isEmpty else {
            statusMessage = AppError.unsupportedSharedContent.localizedDescription
            return
        }

        translate()
    }

    func translate() {
        guard !isTranslating else { return }
        translatedText = ""
        statusMessage = "Translating..."
        isTranslating = true

        Task {
            defer { isTranslating = false }
            do {
                let engine = OpenAITranslationEngine(apiKeyProvider: { [keychainStore] in
                    try keychainStore.loadAPIKey()
                })
                let service = TranslationService(engine: engine)
                let result = try await service.translate(sharedText, targetLanguage: selectedLanguage)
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
}
