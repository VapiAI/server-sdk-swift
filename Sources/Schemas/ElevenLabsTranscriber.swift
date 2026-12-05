import Foundation

/// Configuration for transcribing speech during assistant conversations with ElevenLabs, including model, language, speech thresholds, and fallback settings.
public struct ElevenLabsTranscriber: Codable, Hashable, Sendable {
    /// This is the model that will be used for the transcription.
    public let model: ElevenLabsTranscriberModel?
    /// How ElevenLabs commits transcripts. Defaults to turn_prediction for scribe_v3_live and vad for other models.
    /// turn_prediction lets ElevenLabs' turn model decide the end of a turn (scribe_v3_live only).
    /// VAD parameters still apply as a silence fallback with turn_prediction.
    /// An explicit startSpeakingPlan.smartEndpointingPlan or enabled legacy smartEndpointingEnabled takes precedence over native turn endpointing.
    /// When native turn endpointing is active, startSpeakingPlan.customEndpointingRules and transcriptionEndpointingPlan delays are bypassed.
    /// Member/squad overrides inherit the model; if the effective model is not scribe_v3_live, an inherited native strategy is normalized to vad.
    public let commitStrategy: ElevenLabsTranscriberCommitStrategy?
    /// Language for transcription. `multi` enables automatic code-switching on scribe_v3_live.
    public let language: ElevenLabsTranscriberLanguage?
    /// Language detection hints for scribe_v3_live. Duplicates are removed; [] explicitly clears inherited hints.
    public let languages: [ElevenLabsTranscriberLanguagesItem]?
    /// Words or phrases to bias the transcription towards, such as product names. Supported on scribe_v2 (up to 100 terms of 50 characters each) and scribe_v2_realtime or scribe_v3_live (up to 50 terms of 20 characters each). Each term has at most 5 words and none of `< > { } [ ] \`. Adds ElevenLabs' keyterm prompting rate to the transcriber cost.
    public let keyterms: [String]?
    /// This is the number of seconds of silence before VAD commits (0.3-3.0).
    public let silenceThresholdSeconds: Double?
    /// This is the VAD sensitivity (0.1-0.9, lower indicates more sensitive).
    public let confidenceThreshold: Double?
    /// This is the minimum speech duration for VAD (50-2000ms).
    public let minSpeechDurationMs: Double?
    /// This is the minimum silence duration for VAD (50-2000ms).
    public let minSilenceDurationMs: Double?
    /// This is the plan for transcriber provider fallbacks in the event that the primary transcriber provider fails.
    public let fallbackPlan: FallbackTranscriberPlan?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        model: ElevenLabsTranscriberModel? = nil,
        commitStrategy: ElevenLabsTranscriberCommitStrategy? = nil,
        language: ElevenLabsTranscriberLanguage? = nil,
        languages: [ElevenLabsTranscriberLanguagesItem]? = nil,
        keyterms: [String]? = nil,
        silenceThresholdSeconds: Double? = nil,
        confidenceThreshold: Double? = nil,
        minSpeechDurationMs: Double? = nil,
        minSilenceDurationMs: Double? = nil,
        fallbackPlan: FallbackTranscriberPlan? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.model = model
        self.commitStrategy = commitStrategy
        self.language = language
        self.languages = languages
        self.keyterms = keyterms
        self.silenceThresholdSeconds = silenceThresholdSeconds
        self.confidenceThreshold = confidenceThreshold
        self.minSpeechDurationMs = minSpeechDurationMs
        self.minSilenceDurationMs = minSilenceDurationMs
        self.fallbackPlan = fallbackPlan
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.model = try container.decodeIfPresent(ElevenLabsTranscriberModel.self, forKey: .model)
        self.commitStrategy = try container.decodeIfPresent(ElevenLabsTranscriberCommitStrategy.self, forKey: .commitStrategy)
        self.language = try container.decodeIfPresent(ElevenLabsTranscriberLanguage.self, forKey: .language)
        self.languages = try container.decodeIfPresent([ElevenLabsTranscriberLanguagesItem].self, forKey: .languages)
        self.keyterms = try container.decodeIfPresent([String].self, forKey: .keyterms)
        self.silenceThresholdSeconds = try container.decodeIfPresent(Double.self, forKey: .silenceThresholdSeconds)
        self.confidenceThreshold = try container.decodeIfPresent(Double.self, forKey: .confidenceThreshold)
        self.minSpeechDurationMs = try container.decodeIfPresent(Double.self, forKey: .minSpeechDurationMs)
        self.minSilenceDurationMs = try container.decodeIfPresent(Double.self, forKey: .minSilenceDurationMs)
        self.fallbackPlan = try container.decodeIfPresent(FallbackTranscriberPlan.self, forKey: .fallbackPlan)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.model, forKey: .model)
        try container.encodeIfPresent(self.commitStrategy, forKey: .commitStrategy)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encodeIfPresent(self.languages, forKey: .languages)
        try container.encodeIfPresent(self.keyterms, forKey: .keyterms)
        try container.encodeIfPresent(self.silenceThresholdSeconds, forKey: .silenceThresholdSeconds)
        try container.encodeIfPresent(self.confidenceThreshold, forKey: .confidenceThreshold)
        try container.encodeIfPresent(self.minSpeechDurationMs, forKey: .minSpeechDurationMs)
        try container.encodeIfPresent(self.minSilenceDurationMs, forKey: .minSilenceDurationMs)
        try container.encodeIfPresent(self.fallbackPlan, forKey: .fallbackPlan)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case model
        case commitStrategy
        case language
        case languages
        case keyterms
        case silenceThresholdSeconds
        case confidenceThreshold
        case minSpeechDurationMs
        case minSilenceDurationMs
        case fallbackPlan
    }
}