import Foundation

/// This is the Google model that will be used.
public enum GoogleModelModel: String, Codable, Hashable, CaseIterable, Sendable {
    case gemini4Hydrogen = "gemini-4-hydrogen"
    case geminiLive1 = "gemini-live-1"
    case gemini4Live = "gemini-4-live"
    case geminiLiveDuplex1 = "gemini-live-duplex-1"
    case gemini38Flash = "gemini-3.8-flash"
    case gemini35Flash = "gemini-3.5-flash"
    case gemini31FlashLite = "gemini-3.1-flash-lite"
    case gemini3FlashPreview = "gemini-3-flash-preview"
    case gemini25Pro = "gemini-2.5-pro"
    case gemini25Flash = "gemini-2.5-flash"
    case gemini25FlashLite = "gemini-2.5-flash-lite"
    case gemini20FlashThinkingExp = "gemini-2.0-flash-thinking-exp"
    case gemini20ProExp0205 = "gemini-2.0-pro-exp-02-05"
    case gemini20Flash = "gemini-2.0-flash"
    case gemini20FlashLite = "gemini-2.0-flash-lite"
    case gemini20FlashExp = "gemini-2.0-flash-exp"
    case gemini20FlashRealtimeExp = "gemini-2.0-flash-realtime-exp"
    case gemini15Flash = "gemini-1.5-flash"
    case gemini15Flash002 = "gemini-1.5-flash-002"
    case gemini15Pro = "gemini-1.5-pro"
    case gemini15Pro002 = "gemini-1.5-pro-002"
    case gemini10Pro = "gemini-1.0-pro"
}