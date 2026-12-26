import Foundation

public struct UserMessageMetadata: Codable, Hashable, Sendable {
    /// Distinct language codes reported by the transcriber for this message's
    /// final transcript fragments, in first-reported order. Absent when the
    /// transcriber did not report a language. Does not include configured defaults.
    public let detectedLanguages: [String]?
    /// Per-word confidence scores from the transcriber. After consecutive
    /// transcript fragments are merged into one message the list covers the whole
    /// merged message, or is absent when any fragment lacked word scores.
    public let wordLevelConfidence: [TranscriptWordConfidence]?
    /// Marks a message injected out-of-band rather than produced by the
    /// transcriber (e.g. an inbound SMS relayed into the conversation).
    public let type: String?
    /// The channel or address the out-of-band message arrived from (e.g. the
    /// sender's phone number for an SMS).
    public let source: String?
    /// Marks a completed keypad entry (`User's Keypad Entry: <digits>`) when
    /// `keypadInputPlan.triggerResponseEnabled` is `false`. Tagged entries stay
    /// separate in transcripts and in OpenAI-format message history. Anthropic,
    /// Google, Mistral, and Perplexity use a newline between the entry and adjacent
    /// speech when they share a turn. Workflow conversation nodes and smart
    /// endpointing use the latest speech without the tagged entry.
    public let keypadEntry: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        detectedLanguages: [String]? = nil,
        wordLevelConfidence: [TranscriptWordConfidence]? = nil,
        type: String? = nil,
        source: String? = nil,
        keypadEntry: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.detectedLanguages = detectedLanguages
        self.wordLevelConfidence = wordLevelConfidence
        self.type = type
        self.source = source
        self.keypadEntry = keypadEntry
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.detectedLanguages = try container.decodeIfPresent([String].self, forKey: .detectedLanguages)
        self.wordLevelConfidence = try container.decodeIfPresent([TranscriptWordConfidence].self, forKey: .wordLevelConfidence)
        self.type = try container.decodeIfPresent(String.self, forKey: .type)
        self.source = try container.decodeIfPresent(String.self, forKey: .source)
        self.keypadEntry = try container.decodeIfPresent(Bool.self, forKey: .keypadEntry)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.detectedLanguages, forKey: .detectedLanguages)
        try container.encodeIfPresent(self.wordLevelConfidence, forKey: .wordLevelConfidence)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.source, forKey: .source)
        try container.encodeIfPresent(self.keypadEntry, forKey: .keypadEntry)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case detectedLanguages
        case wordLevelConfidence
        case type
        case source
        case keypadEntry
    }
}