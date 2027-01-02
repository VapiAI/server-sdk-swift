import Foundation

public struct ElevenLabsAliasRule: Codable, Hashable, Sendable {
    /// The string to be replaced in pronunciation
    public let stringToReplace: String
    /// Whether `stringToReplace` matches only with the same letter case.
    public let caseSensitive: Bool?
    /// Whether `stringToReplace` matches only as a whole word, not inside a longer word.
    public let wordBoundaries: Bool?
    /// The replacement string for alias pronunciation
    public let alias: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        stringToReplace: String,
        caseSensitive: Bool? = nil,
        wordBoundaries: Bool? = nil,
        alias: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.stringToReplace = stringToReplace
        self.caseSensitive = caseSensitive
        self.wordBoundaries = wordBoundaries
        self.alias = alias
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.stringToReplace = try container.decode(String.self, forKey: .stringToReplace)
        self.caseSensitive = try container.decodeIfPresent(Bool.self, forKey: .caseSensitive)
        self.wordBoundaries = try container.decodeIfPresent(Bool.self, forKey: .wordBoundaries)
        self.alias = try container.decode(String.self, forKey: .alias)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.stringToReplace, forKey: .stringToReplace)
        try container.encodeIfPresent(self.caseSensitive, forKey: .caseSensitive)
        try container.encodeIfPresent(self.wordBoundaries, forKey: .wordBoundaries)
        try container.encode(self.alias, forKey: .alias)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case stringToReplace
        case caseSensitive
        case wordBoundaries
        case alias
    }
}