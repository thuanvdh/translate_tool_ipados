import Foundation

enum AppError: Error, Equatable, LocalizedError {
    case emptyInput
    case inputTooLong(limit: Int)
    case missingAPIKey
    case unauthorized
    case rateLimited
    case network(String)
    case timeout
    case invalidResponse
    case unsupportedSharedContent

    var errorDescription: String? {
        switch self {
        case .emptyInput:
            return "No text was provided."
        case .inputTooLong(let limit):
            return "Text is too long. Please use up to \(limit) characters."
        case .missingAPIKey:
            return "OpenAI API key is missing. Open the main app and save your key."
        case .unauthorized:
            return "OpenAI rejected the API key."
        case .rateLimited:
            return "OpenAI rate limit reached. Please try again later."
        case .network(let message):
            return "Network error: \(message)"
        case .timeout:
            return "The translation request timed out."
        case .invalidResponse:
            return "The translation response could not be read."
        case .unsupportedSharedContent:
            return "Tool Translate could not read text from this share item."
        }
    }
}
