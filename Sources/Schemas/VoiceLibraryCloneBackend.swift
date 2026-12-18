import Foundation

/// The provider that produced the clone (e.g. 'xai'). The voice `provider`
/// stays 'vapi'; this records the underlying backend. Unset for non-cloned voices.
public enum VoiceLibraryCloneBackend: String, Codable, Hashable, CaseIterable, Sendable {
    case xai
    case openaiPrompt = "openai-prompt"
}