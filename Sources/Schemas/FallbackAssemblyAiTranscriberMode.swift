import Foundation

/// This is the transcription mode used by the Universal Pro and AssemblyAI STT 3.7 speech models.
/// 
/// @default 'balanced'
public enum FallbackAssemblyAiTranscriberMode: String, Codable, Hashable, CaseIterable, Sendable {
    case maxAccuracy = "max_accuracy"
    case minLatency = "min_latency"
    case balanced
}