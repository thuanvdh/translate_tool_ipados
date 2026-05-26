# Tool Translate iPad Design

## Understanding Summary

- Build an iPadOS version of the macOS Tool Translate app in this folder.
- The app has a main SwiftUI app and a Share Extension.
- The main app supports manual paste/type translation and API key settings.
- The Share Extension receives selected text through the iPadOS Share Sheet and translates inside the sheet.
- Target platform is iPadOS 16+.
- Users enter their OpenAI API key; it is stored in Keychain.
- Translation history and translated text cache are not stored.

## Assumptions

- iPadOS cannot support macOS-style global selected-text capture.
- The primary iPadOS workflow is selected text -> Share -> Tool Translate.
- MVP input limit remains 6,000 characters.
- Translation timeout remains 30 seconds.
- UI is intentionally basic.
- The initial project keeps shared core files in `Shared/Core` and includes them in both targets.

## Decision Log

| Decision | Alternatives Considered | Rationale |
| --- | --- | --- |
| Build app + Share Extension | Standalone only, extension only | Supports selected text from other apps through Share Sheet. |
| Use Share Sheet for selected text | Global capture | iPadOS does not allow global selected-text capture for normal apps. |
| Target iPadOS 16+ | iPadOS 15+, iPadOS 17+ | Good compatibility while keeping modern SwiftUI available. |
| User-supplied API key | Hardcoded key, backend proxy | Matches macOS MVP and avoids backend infrastructure. |
| Shared Keychain access group | Separate extension key | Extension needs to translate immediately. |
| No history/cache | Local history, favorites | Keeps privacy surface small. |
| Basic UI | Polished UI | Prioritizes a working conversion. |

## Architecture

- `Shared/Core`: translation models, service, OpenAI engine, app errors, and Keychain storage.
- `ToolTranslateiPad`: SwiftUI app for manual translation and settings.
- `ToolTranslateShareExtension`: UIKit extension host with SwiftUI content for shared text translation.
- `ToolTranslateiPad.xcodeproj`: app and extension targets.
- `Package.swift`: SwiftPM target for core unit tests.

## Data Flow

1. User selects text in a source app.
2. User opens Share Sheet and chooses Tool Translate.
3. Share Extension extracts plain text from `NSExtensionItem`.
4. Extension loads the API key from shared Keychain.
5. `TranslationService` validates input and calls `OpenAITranslationEngine`.
6. Extension displays loading, result, or error state.
7. User can copy result or close the sheet.

## Risks

- Some apps do not expose selected text to Share Sheet.
- Shared Keychain requires signing and entitlements to be configured in Xcode for device builds.
- Share extensions have limited execution time; very slow networks may fail.
