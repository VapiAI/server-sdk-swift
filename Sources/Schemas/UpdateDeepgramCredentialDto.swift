import Foundation

public struct UpdateDeepgramCredentialDto: Codable, Hashable, Sendable {
    public let provider: UpdateDeepgramCredentialDtoProvider?
    /// This is not returned in the API.
    public let apiKey: String?
    /// This is the name of credential. This is just for your reference.
    public let name: String?
    /// This is the URL of the Deepgram API to use. Defaults to your region's endpoint, such as api.deepgram.com.
    /// In `POST /credential` and `PATCH /credential/{id}`, a host outside `deepgram.com`, such as a self-hosted instance, requires [Vapi's approval](https://docs.vapi.ai/providers/integrations#use-a-self-hosted-deepgram-or-cartesia-endpoint) for your organization.
    /// Flux transcription and text-to-speech over WebSocket do not use this URL.
    public let apiUrl: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        provider: UpdateDeepgramCredentialDtoProvider? = nil,
        apiKey: String? = nil,
        name: String? = nil,
        apiUrl: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.provider = provider
        self.apiKey = apiKey
        self.name = name
        self.apiUrl = apiUrl
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.provider = try container.decodeIfPresent(UpdateDeepgramCredentialDtoProvider.self, forKey: .provider)
        self.apiKey = try container.decodeIfPresent(String.self, forKey: .apiKey)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.apiUrl = try container.decodeIfPresent(String.self, forKey: .apiUrl)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.provider, forKey: .provider)
        try container.encodeIfPresent(self.apiKey, forKey: .apiKey)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.apiUrl, forKey: .apiUrl)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case provider
        case apiKey
        case name
        case apiUrl
    }
}