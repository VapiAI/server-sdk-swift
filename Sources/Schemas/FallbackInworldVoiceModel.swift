import Foundation

/// This is the model that will be used.
public enum FallbackInworldVoiceModel: String, Codable, Hashable, CaseIterable, Sendable {
    case inworldTts1 = "inworld-tts-1"
    case inworldTts15Max = "inworld-tts-1.5-max"
    case inworldTts15Mini = "inworld-tts-1.5-mini"
    case inworldTts2 = "inworld-tts-2"
    case inworldTts2Flash = "inworld-tts-2-flash"
}