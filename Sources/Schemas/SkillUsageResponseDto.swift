import Foundation

public struct SkillUsageResponseDto: Codable, Hashable, Sendable {
    /// These are the assistants that use the skill: followers of the latest
    /// version first, then each saved assistant version that uses it and still
    /// serves calls (its current version, or an older one a squad or the
    /// traffic allocation in effect routes to).
    public let results: [SkillUsageAssistantDto]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        results: [SkillUsageAssistantDto],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.results = results
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.results = try container.decode([SkillUsageAssistantDto].self, forKey: .results)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.results, forKey: .results)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case results
    }
}