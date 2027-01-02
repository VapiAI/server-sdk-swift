import Foundation

public struct SimulationRunResultAction: Codable, Hashable, Sendable {
    public let type: SimulationRunResultActionType
    /// Omit to use the organization server, its configured headers and secret, and only the credential explicitly selected by its credentialId. No implicit credential fallback is used.
    public let server: SimulationRunResultServer?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        type: SimulationRunResultActionType,
        server: SimulationRunResultServer? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.type = type
        self.server = server
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.decode(SimulationRunResultActionType.self, forKey: .type)
        self.server = try container.decodeIfPresent(SimulationRunResultServer.self, forKey: .server)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.type, forKey: .type)
        try container.encodeIfPresent(self.server, forKey: .server)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
        case server
    }
}