import Foundation

public struct AzureOpenAiCredential: Codable, Hashable, Sendable {
    public let provider: AzureOpenAiCredentialProvider
    public let region: AzureOpenAiCredentialRegion
    public let models: [AzureOpenAiCredentialModelsItem]
    /// This is not returned in the API.
    public let openAiKey: String
    /// This is not returned in the API.
    public let ocpApimSubscriptionKey: String?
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
    /// These are the names of your Azure deployments, one entry for every model in `models`. Omit the field when every deployment is named after its model; once it has any entry, a model with no entry is rejected, so a deployment named after its model takes `{ "model": "<model>", "name": "<model>" }`. Requests use the first of the org's keys that matches the region (on a live call, also the model), so an org holding two keys for the same region and model should pin `credentialIds` on its assistants.
    public let deployments: [AzureOpenAiDeployment]?
    /// This is the base endpoint URL of your Azure OpenAI resource, such as https://your-resource.openai.azure.com.
    /// `POST /credential` and `PATCH /credential/{id}` accept hosts on `openai.azure.com`, `cognitiveservices.azure.com`, `services.ai.azure.com` and `api.cognitive.microsoft.com`, including subdomains. Any other host, such as an Azure API Management gateway (`azure-api.net`), requires [Vapi's approval](https://docs.vapi.ai/providers/model/azure-openai#api-management-endpoints) for your organization.
    public let openAiEndpoint: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        provider: AzureOpenAiCredentialProvider,
        region: AzureOpenAiCredentialRegion,
        models: [AzureOpenAiCredentialModelsItem],
        openAiKey: String,
        ocpApimSubscriptionKey: String? = nil,
        id: String,
        orgId: String,
        createdAt: Date,
        updatedAt: Date,
        name: String? = nil,
        deployments: [AzureOpenAiDeployment]? = nil,
        openAiEndpoint: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.provider = provider
        self.region = region
        self.models = models
        self.openAiKey = openAiKey
        self.ocpApimSubscriptionKey = ocpApimSubscriptionKey
        self.id = id
        self.orgId = orgId
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.name = name
        self.deployments = deployments
        self.openAiEndpoint = openAiEndpoint
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.provider = try container.decode(AzureOpenAiCredentialProvider.self, forKey: .provider)
        self.region = try container.decode(AzureOpenAiCredentialRegion.self, forKey: .region)
        self.models = try container.decode([AzureOpenAiCredentialModelsItem].self, forKey: .models)
        self.openAiKey = try container.decode(String.self, forKey: .openAiKey)
        self.ocpApimSubscriptionKey = try container.decodeIfPresent(String.self, forKey: .ocpApimSubscriptionKey)
        self.id = try container.decode(String.self, forKey: .id)
        self.orgId = try container.decode(String.self, forKey: .orgId)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.deployments = try container.decodeIfPresent([AzureOpenAiDeployment].self, forKey: .deployments)
        self.openAiEndpoint = try container.decode(String.self, forKey: .openAiEndpoint)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.provider, forKey: .provider)
        try container.encode(self.region, forKey: .region)
        try container.encode(self.models, forKey: .models)
        try container.encode(self.openAiKey, forKey: .openAiKey)
        try container.encodeIfPresent(self.ocpApimSubscriptionKey, forKey: .ocpApimSubscriptionKey)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.orgId, forKey: .orgId)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.deployments, forKey: .deployments)
        try container.encode(self.openAiEndpoint, forKey: .openAiEndpoint)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case provider
        case region
        case models
        case openAiKey = "openAIKey"
        case ocpApimSubscriptionKey
        case id
        case orgId
        case createdAt
        case updatedAt
        case name
        case deployments
        case openAiEndpoint = "openAIEndpoint"
    }
}