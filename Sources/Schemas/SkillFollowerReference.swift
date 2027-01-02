import Foundation

public struct SkillFollowerReference: Codable, Hashable, Sendable {
    /// This is the kind of row that follows the skill. Always `assistant_version`.
    public let sourceType: SkillFollowerReferenceSourceType
    /// This is the unique identifier of the saved assistant version.
    public let sourceId: String
    /// This is the unique identifier of the assistant the version belongs to.
    public let assistantId: String
    /// This is the public version label of the assistant version, e.g. "v3".
    public let version: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        sourceType: SkillFollowerReferenceSourceType,
        sourceId: String,
        assistantId: String,
        version: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.sourceType = sourceType
        self.sourceId = sourceId
        self.assistantId = assistantId
        self.version = version
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.sourceType = try container.decode(SkillFollowerReferenceSourceType.self, forKey: .sourceType)
        self.sourceId = try container.decode(String.self, forKey: .sourceId)
        self.assistantId = try container.decode(String.self, forKey: .assistantId)
        self.version = try container.decode(String.self, forKey: .version)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.sourceType, forKey: .sourceType)
        try container.encode(self.sourceId, forKey: .sourceId)
        try container.encode(self.assistantId, forKey: .assistantId)
        try container.encode(self.version, forKey: .version)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case sourceType
        case sourceId
        case assistantId
        case version
    }
}