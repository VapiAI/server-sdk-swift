import Foundation

/// This is the Rime speech-to-speech model that will be used. Requires a Rime AI voice.
public enum RimeAiModelModel: String, Codable, Hashable, CaseIterable, Sendable {
    case prism
}