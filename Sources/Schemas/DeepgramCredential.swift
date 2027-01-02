import Foundation

public struct DeepgramCredential: Codable, Hashable, Sendable {
    public let provider: DeepgramCredentialProvider
    /// This is not returned in the API.
    public let apiKey: String
    /// This is the unique identifier for the credential.
    public let id: String
    /// This is the unique identifier for the org that this credential belongs to.
    public let orgId: String
    /// This is the ISO 8601 date-time string of when the credential was created.
    public let createdAt: Date
    /// This is the ISO 8601 date-time string of when the assistant was last updated.
    public let updatedAt: Date
    /// This is the name of credential. This is just for your reference.
    public let name: String?
    /// This is the URL of the Deepgram API to use. Defaults to your region's endpoint, such as api.deepgram.com.
    /// In `POST /credential` and `PATCH /credential/{id}`, a host outside `deepgram.com`, such as a self-hosted instance, requires [Vapi's approval](https://docs.vapi.ai/providers/integrations#use-a-self-hosted-deepgram-or-cartesia-endpoint) for your organization.
    /// Flux transcription and text-to-speech over WebSocket do not use this URL.
    public let apiUrl: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        provider: DeepgramCredentialProvider,
        apiKey: String,
        id: String,
        orgId: String,
        createdAt: Date,
        updatedAt: Date,
        name: String? = nil,
        apiUrl: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.provider = provider
        self.apiKey = apiKey
        self.id = id
        self.orgId = orgId
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.name = name
        self.apiUrl = apiUrl
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.provider = try container.decode(DeepgramCredentialProvider.self, forKey: .provider)
        self.apiKey = try container.decode(String.self, forKey: .apiKey)
        self.id = try container.decode(String.self, forKey: .id)
        self.orgId = try container.decode(String.self, forKey: .orgId)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.apiUrl = try container.decodeIfPresent(String.self, forKey: .apiUrl)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.provider, forKey: .provider)
        try container.encode(self.apiKey, forKey: .apiKey)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.orgId, forKey: .orgId)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.apiUrl, forKey: .apiUrl)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case provider
        case apiKey
        case id
        case orgId
        case createdAt
        case updatedAt
        case name
        case apiUrl
    }
}