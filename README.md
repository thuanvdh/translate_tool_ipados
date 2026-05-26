# Tool Translate iPad

Tool Translate iPad is a basic iPadOS app plus Share Extension for translating text with OpenAI.

## Main Flow

1. Open the app.
2. Save your OpenAI API key.
3. Select text in another app.
4. Choose Share.
5. Choose Tool Translate.
6. Read the translation in the share sheet and copy it if needed.

The main app also supports manual paste/type translation.

## Requirements

- iPadOS 16 or newer.
- Xcode 26.5 or newer was used for the initial scaffold.
- An OpenAI API key.

## Build

```bash
xcodebuild -project ToolTranslateiPad.xcodeproj -scheme ToolTranslateiPad -destination generic/platform=iOS -derivedDataPath ./DerivedData CODE_SIGNING_ALLOWED=NO build
swift test
```

For device builds, configure a development team in Xcode so the app and extension can use the shared Keychain access group.

## Privacy

Text is sent to OpenAI only when you request translation. The app does not store translation history and does not cache translated text. The OpenAI API key is stored in Keychain.

## iPadOS Limitation

iPadOS does not allow a normal app to globally read selected text from every other app. The supported workflow is selected text -> Share -> Tool Translate. Apps that do not expose selected text to the Share Sheet require copying text and pasting into the main app.
