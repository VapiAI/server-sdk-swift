import Foundation

public struct GuardrailAccess: Codable, Hashable, Sendable {
    /// Only `enabled` may configure guardrails. `compliance-restricted` means the organization's compliance settings, or a HIPAA route this deployment cannot run, keep guardrails off; `disabled` means guardrails are not rolled out to it.
    public let access: GuardrailAccessAccess
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        access: GuardrailAccessAccess,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.access = access
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.access = try container.decode(GuardrailAccessAccess.self, forKey: .access)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.access, forKey: .access)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case access
    }
}