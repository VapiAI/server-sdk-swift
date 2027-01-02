import Foundation

public struct ProviderFailedDetails: Codable, Hashable, Sendable {
    /// The voice, transcriber, or model provider.
    public let provider: String
    /// The voice ID when the voice exposes one.
    public let voiceId: String?
    /// The transcriber or language model, when available.
    public let model: String?
    /// The existing call ended reason code for this provider failure.
    public let reason: ProviderFailedDetailsReason
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        provider: String,
        voiceId: String? = nil,
        model: String? = nil,
        reason: ProviderFailedDetailsReason,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.provider = provider
        self.voiceId = voiceId
        self.model = model
        self.reason = reason
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.provider = try container.decode(String.self, forKey: .provider)
        self.voiceId = try container.decodeIfPresent(String.self, forKey: .voiceId)
        self.model = try container.decodeIfPresent(String.self, forKey: .model)
        self.reason = try container.decode(ProviderFailedDetailsReason.self, forKey: .reason)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.provider, forKey: .provider)
        try container.encodeIfPresent(self.voiceId, forKey: .voiceId)
        try container.encodeIfPresent(self.model, forKey: .model)
        try container.encode(self.reason, forKey: .reason)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case provider
        case voiceId
        case model
        case reason
    }
}