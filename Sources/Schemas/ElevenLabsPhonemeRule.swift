import Foundation

public struct ElevenLabsPhonemeRule: Codable, Hashable, Sendable {
    /// The string to be replaced in pronunciation
    public let stringToReplace: String
    /// Whether `stringToReplace` matches only with the same letter case.
    public let caseSensitive: Bool?
    /// Whether `stringToReplace` matches only as a whole word, not inside a longer word.
    public let wordBoundaries: Bool?
    /// The pronunciation in the chosen alphabet. An `ipa` phoneme must be wrapped in forward slashes, e.g. `/həˈloʊ/`; create rejects one without them.
    public let phoneme: String
    /// The phonetic alphabet used
    public let alphabet: ElevenLabsPhonemeRuleAlphabet
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        stringToReplace: String,
        caseSensitive: Bool? = nil,
        wordBoundaries: Bool? = nil,
        phoneme: String,
        alphabet: ElevenLabsPhonemeRuleAlphabet,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.stringToReplace = stringToReplace
        self.caseSensitive = caseSensitive
        self.wordBoundaries = wordBoundaries
        self.phoneme = phoneme
        self.alphabet = alphabet
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.stringToReplace = try container.decode(String.self, forKey: .stringToReplace)
        self.caseSensitive = try container.decodeIfPresent(Bool.self, forKey: .caseSensitive)
        self.wordBoundaries = try container.decodeIfPresent(Bool.self, forKey: .wordBoundaries)
        self.phoneme = try container.decode(String.self, forKey: .phoneme)
        self.alphabet = try container.decode(ElevenLabsPhonemeRuleAlphabet.self, forKey: .alphabet)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.stringToReplace, forKey: .stringToReplace)
        try container.encodeIfPresent(self.caseSensitive, forKey: .caseSensitive)
        try container.encodeIfPresent(self.wordBoundaries, forKey: .wordBoundaries)
        try container.encode(self.phoneme, forKey: .phoneme)
        try container.encode(self.alphabet, forKey: .alphabet)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case stringToReplace
        case caseSensitive
        case wordBoundaries
        case phoneme
        case alphabet
    }
}