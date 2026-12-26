import Foundation

public struct PostGoodbyeEndCallPlan: Codable, Hashable, Sendable {
    /// Phrases the assistant actually says to close the conversation.
    public let closingPhrases: [String]
    /// Time the caller has to reply after the assistant has finished saying goodbye.
    public let silenceTimeoutSeconds: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        closingPhrases: [String],
        silenceTimeoutSeconds: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.closingPhrases = closingPhrases
        self.silenceTimeoutSeconds = silenceTimeoutSeconds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.closingPhrases = try container.decode([String].self, forKey: .closingPhrases)
        self.silenceTimeoutSeconds = try container.decodeIfPresent(Int.self, forKey: .silenceTimeoutSeconds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.closingPhrases, forKey: .closingPhrases)
        try container.encodeIfPresent(self.silenceTimeoutSeconds, forKey: .silenceTimeoutSeconds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case closingPhrases
        case silenceTimeoutSeconds
    }
}