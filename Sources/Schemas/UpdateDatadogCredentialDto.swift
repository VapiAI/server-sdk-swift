import Foundation

public struct UpdateDatadogCredentialDto: Codable, Hashable, Sendable {
    public let provider: UpdateDatadogCredentialDtoProvider?
    /// The Datadog API key. Not returned in the API.
    public let apiKey: String?
    /// The Datadog site where traces will be sent.
    public let site: UpdateDatadogCredentialDtoSite?
    /// This is the name of credential. This is just for your reference.
    public let name: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        provider: UpdateDatadogCredentialDtoProvider? = nil,
        apiKey: String? = nil,
        site: UpdateDatadogCredentialDtoSite? = nil,
        name: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.provider = provider
        self.apiKey = apiKey
        self.site = site
        self.name = name
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.provider = try container.decodeIfPresent(UpdateDatadogCredentialDtoProvider.self, forKey: .provider)
        self.apiKey = try container.decodeIfPresent(String.self, forKey: .apiKey)
        self.site = try container.decodeIfPresent(UpdateDatadogCredentialDtoSite.self, forKey: .site)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.provider, forKey: .provider)
        try container.encodeIfPresent(self.apiKey, forKey: .apiKey)
        try container.encodeIfPresent(self.site, forKey: .site)
        try container.encodeIfPresent(self.name, forKey: .name)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case provider
        case apiKey
        case site
        case name
    }
}