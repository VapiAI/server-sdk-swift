import Foundation

/// This is the speech model used for the streaming session.
/// Keyterms prompting is supported on universal-streaming-english, the Universal Pro models, and both AssemblyAI STT 3.7 models.
/// assemblyai-stt-3-7-realtime-agent is optimized for voice agents; assemblyai-stt-3-7-realtime is optimized for general real-time transcription.
/// @default 'universal-streaming-english'
public enum FallbackAssemblyAiTranscriberSpeechModel: String, Codable, Hashable, CaseIterable, Sendable {
    case universalStreamingEnglish = "universal-streaming-english"
    case universalStreamingMultilingual = "universal-streaming-multilingual"
    case universal35Pro = "universal-3-5-pro"
    case universal36Pro = "universal-3-6-pro"
    case assemblyaiStt37RealtimeAgent = "assemblyai-stt-3-7-realtime-agent"
    case assemblyaiStt37Realtime = "assemblyai-stt-3-7-realtime"
}