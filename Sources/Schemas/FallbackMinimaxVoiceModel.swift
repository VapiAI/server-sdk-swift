import Foundation

/// This is the model that will be used.
/// The -hd models are optimized for high-fidelity applications like voiceovers and audiobooks.
/// The -turbo models are designed for real-time applications with low latency.
/// 
/// @default "speech-02-turbo"
public enum FallbackMinimaxVoiceModel: String, Codable, Hashable, CaseIterable, Sendable {
    case speech02Hd = "speech-02-hd"
    case speech02Turbo = "speech-02-turbo"
    case speech25TurboPreview = "speech-2.5-turbo-preview"
    case speech26Hd = "speech-2.6-hd"
    case speech26Turbo = "speech-2.6-turbo"
    case speech28Hd = "speech-2.8-hd"
    case speech28Turbo = "speech-2.8-turbo"
}