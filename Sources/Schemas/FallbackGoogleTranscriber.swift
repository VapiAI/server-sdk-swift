import Foundation

/// Fallback configuration for transcribing speech with Google, including model and language.
public struct FallbackGoogleTranscriber: Codable, Hashable, Sendable {
    /// This is the model that will be used for the transcription.
    public let model: FallbackGoogleTranscriberModel?
    /// This is the language that will be set for the transcription.
    public let language: FallbackGoogleTranscriberLanguage?
    /// Domain-specific terms and proper nouns to boost during transcription.
    /// Supported by `gemini-transcribe-live-1` (up to 1,000 terms).
    public let customVocabulary: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        model: FallbackGoogleTranscriberModel? = nil,
        language: FallbackGoogleTranscriberLanguage? = nil,
        customVocabulary: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.model = model
        self.language = language
        self.customVocabulary = customVocabulary
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.model = try container.decodeIfPresent(FallbackGoogleTranscriberModel.self, forKey: .model)
        self.language = try container.decodeIfPresent(FallbackGoogleTranscriberLanguage.self, forKey: .language)
        self.customVocabulary = try container.decodeIfPresent([String].self, forKey: .customVocabulary)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.model, forKey: .model)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encodeIfPresent(self.customVocabulary, forKey: .customVocabulary)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case model
        case language
        case customVocabulary
    }
}