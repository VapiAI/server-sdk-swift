import Foundation

/// Controls how expressive `inworld-tts-2` is. Only supported on `inworld-tts-2`, which ignores `temperature`. If not provided, Inworld uses `BALANCED`.
/// See https://docs.inworld.ai/tts/capabilities/generating-audio for more details.
public enum FallbackInworldVoiceDeliveryMode: String, Codable, Hashable, CaseIterable, Sendable {
    case stable = "STABLE"
    case balanced = "BALANCED"
    case creative = "CREATIVE"
}