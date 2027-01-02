import Foundation

public struct ProviderFailedFallback: Codable, Hashable, Sendable {
    /// The voice, transcriber, or model provider.
    public let provider: String
    /// The voice ID when the voice exposes one.
    public let voiceId: String?
    /// The transcriber or language model, when available.
    public let model: String?
    /// Whether the customer configured the replacement or Vapi selected it.
    public let source: ProviderFailedFallbackSource
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        provider: String,
        voiceId: String? = nil,
        model: String? = nil,
        source: ProviderFailedFallbackSource,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.provider = provider
        self.voiceId = voiceId
        self.model = model
        self.source = source
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.provider = try container.decode(String.self, forKey: .provider)
        self.voiceId = try container.decodeIfPresent(String.self, forKey: .voiceId)
        self.model = try container.decodeIfPresent(String.self, forKey: .model)
        self.source = try container.decode(ProviderFailedFallbackSource.self, forKey: .source)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.provider, forKey: .provider)
        try container.encodeIfPresent(self.voiceId, forKey: .voiceId)
        try container.encodeIfPresent(self.model, forKey: .model)
        try container.encode(self.source, forKey: .source)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case provider
        case voiceId
        case model
        case source
    }
}