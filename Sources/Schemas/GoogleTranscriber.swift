import Foundation

/// Configuration for transcribing speech during assistant conversations with Google, including model, language, and fallback settings.
public struct GoogleTranscriber: Codable, Hashable, Sendable {
    /// This is the model that will be used for the transcription.
    public let model: GoogleTranscriberModel?
    /// This is the language that will be set for the transcription.
    public let language: GoogleTranscriberLanguage?
    /// Domain-specific terms and proper nouns to boost during transcription.
    /// Supported by `gemini-transcribe-live-1` (up to 1,000 terms).
    public let customVocabulary: [String]?
    /// This is the plan for transcriber provider fallbacks in the event that the primary transcriber provider fails.
    public let fallbackPlan: FallbackTranscriberPlan?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        model: GoogleTranscriberModel? = nil,
        language: GoogleTranscriberLanguage? = nil,
        customVocabulary: [String]? = nil,
        fallbackPlan: FallbackTranscriberPlan? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.model = model
        self.language = language
        self.customVocabulary = customVocabulary
        self.fallbackPlan = fallbackPlan
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.model = try container.decodeIfPresent(GoogleTranscriberModel.self, forKey: .model)
        self.language = try container.decodeIfPresent(GoogleTranscriberLanguage.self, forKey: .language)
        self.customVocabulary = try container.decodeIfPresent([String].self, forKey: .customVocabulary)
        self.fallbackPlan = try container.decodeIfPresent(FallbackTranscriberPlan.self, forKey: .fallbackPlan)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.model, forKey: .model)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encodeIfPresent(self.customVocabulary, forKey: .customVocabulary)
        try container.encodeIfPresent(self.fallbackPlan, forKey: .fallbackPlan)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case model
        case language
        case customVocabulary
        case fallbackPlan
    }
}