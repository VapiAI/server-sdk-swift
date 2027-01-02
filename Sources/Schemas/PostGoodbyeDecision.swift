import Foundation

public struct PostGoodbyeDecision: Codable, Hashable, Sendable {
    public let answer: PostGoodbyeDecisionAnswer
    public let source: PostGoodbyeDecisionSource
    public let wordsJudged: String?
    public let timestamp: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        answer: PostGoodbyeDecisionAnswer,
        source: PostGoodbyeDecisionSource,
        wordsJudged: String? = nil,
        timestamp: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.answer = answer
        self.source = source
        self.wordsJudged = wordsJudged
        self.timestamp = timestamp
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.answer = try container.decode(PostGoodbyeDecisionAnswer.self, forKey: .answer)
        self.source = try container.decode(PostGoodbyeDecisionSource.self, forKey: .source)
        self.wordsJudged = try container.decodeIfPresent(String.self, forKey: .wordsJudged)
        self.timestamp = try container.decode(Date.self, forKey: .timestamp)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.answer, forKey: .answer)
        try container.encode(self.source, forKey: .source)
        try container.encodeIfPresent(self.wordsJudged, forKey: .wordsJudged)
        try container.encode(self.timestamp, forKey: .timestamp)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case answer
        case source
        case wordsJudged
        case timestamp
    }
}