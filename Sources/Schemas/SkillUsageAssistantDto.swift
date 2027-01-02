import Foundation

public struct SkillUsageAssistantDto: Codable, Hashable, Sendable {
    /// This is the unique identifier of the assistant that uses the skill.
    public let assistantId: String
    /// This is the name of the assistant, or null when it has none.
    public let assistantName: Nullable<String>
    /// This is the saved assistant version that uses the skill, e.g. "v4". Null
    /// for the assistant's live configuration when it follows the skill through
    /// `model.skillIds`.
    public let assistantVersion: Nullable<String>
    /// This is true for the assistant's live configuration or current version,
    /// and false for an older saved version that a squad or the traffic
    /// allocation in effect still routes calls to.
    public let isCurrentVersion: Bool
    /// This is the skill version the assistant version uses: the pinned label,
    /// e.g. "v2", or "latest" when it follows the skill through `model.skillIds`.
    public let skillVersion: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        assistantId: String,
        assistantName: Nullable<String>,
        assistantVersion: Nullable<String>,
        isCurrentVersion: Bool,
        skillVersion: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.assistantId = assistantId
        self.assistantName = assistantName
        self.assistantVersion = assistantVersion
        self.isCurrentVersion = isCurrentVersion
        self.skillVersion = skillVersion
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.assistantId = try container.decode(String.self, forKey: .assistantId)
        self.assistantName = try container.decode(Nullable<String>.self, forKey: .assistantName)
        self.assistantVersion = try container.decode(Nullable<String>.self, forKey: .assistantVersion)
        self.isCurrentVersion = try container.decode(Bool.self, forKey: .isCurrentVersion)
        self.skillVersion = try container.decode(String.self, forKey: .skillVersion)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.assistantId, forKey: .assistantId)
        try container.encode(self.assistantName, forKey: .assistantName)
        try container.encode(self.assistantVersion, forKey: .assistantVersion)
        try container.encode(self.isCurrentVersion, forKey: .isCurrentVersion)
        try container.encode(self.skillVersion, forKey: .skillVersion)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case assistantId
        case assistantName
        case assistantVersion
        case isCurrentVersion
        case skillVersion
    }
}