import Foundation

public struct GuardrailActionToolSummary: Codable, Hashable, Sendable {
    /// Existing saved tool; never an automatically provisioned tool.
    public let id: String
    /// Authenticated owner, also used to scope dashboard caches.
    public let orgId: String
    /// Saved display name, function name, or built-in type as fallback.
    public let name: String
    /// Tool variants supported by guardrail execution.
    public let type: GuardrailActionToolSummaryType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        orgId: String,
        name: String,
        type: GuardrailActionToolSummaryType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.orgId = orgId
        self.name = name
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.orgId = try container.decode(String.self, forKey: .orgId)
        self.name = try container.decode(String.self, forKey: .name)
        self.type = try container.decode(GuardrailActionToolSummaryType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.orgId, forKey: .orgId)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case orgId
        case name
        case type
    }
}