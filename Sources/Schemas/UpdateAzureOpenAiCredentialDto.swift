import Foundation

public struct UpdateAzureOpenAiCredentialDto: Codable, Hashable, Sendable {
    public let provider: UpdateAzureOpenAiCredentialDtoProvider?
    public let region: UpdateAzureOpenAiCredentialDtoRegion?
    public let models: [UpdateAzureOpenAiCredentialDtoModelsItem]?
    /// This is not returned in the API.
    public let openAiKey: String?
    /// This is not returned in the API.
    public let ocpApimSubscriptionKey: String?
    /// This is the name of credential. This is just for your reference.
    public let name: String?
    /// These are the names of your Azure deployments, one entry for every model in `models`. Omit the field when every deployment is named after its model; once it has any entry, a model with no entry is rejected, so a deployment named after its model takes `{ "model": "<model>", "name": "<model>" }`. Requests use the first of the org's keys that matches the region (on a live call, also the model), so an org holding two keys for the same region and model should pin `credentialIds` on its assistants.
    public let deployments: [AzureOpenAiDeployment]?
    /// This is the base endpoint URL of your Azure OpenAI resource, such as https://your-resource.openai.azure.com.
    /// `POST /credential` and `PATCH /credential/{id}` accept hosts on `openai.azure.com`, `cognitiveservices.azure.com`, `services.ai.azure.com` and `api.cognitive.microsoft.com`, including subdomains. Any other host, such as an Azure API Management gateway (`azure-api.net`), requires [Vapi's approval](https://docs.vapi.ai/providers/model/azure-openai#api-management-endpoints) for your organization.
    public let openAiEndpoint: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        provider: UpdateAzureOpenAiCredentialDtoProvider? = nil,
        region: UpdateAzureOpenAiCredentialDtoRegion? = nil,
        models: [UpdateAzureOpenAiCredentialDtoModelsItem]? = nil,
        openAiKey: String? = nil,
        ocpApimSubscriptionKey: String? = nil,
        name: String? = nil,
        deployments: [AzureOpenAiDeployment]? = nil,
        openAiEndpoint: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.provider = provider
        self.region = region
        self.models = models
        self.openAiKey = openAiKey
        self.ocpApimSubscriptionKey = ocpApimSubscriptionKey
        self.name = name
        self.deployments = deployments
        self.openAiEndpoint = openAiEndpoint
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.provider = try container.decodeIfPresent(UpdateAzureOpenAiCredentialDtoProvider.self, forKey: .provider)
        self.region = try container.decodeIfPresent(UpdateAzureOpenAiCredentialDtoRegion.self, forKey: .region)
        self.models = try container.decodeIfPresent([UpdateAzureOpenAiCredentialDtoModelsItem].self, forKey: .models)
        self.openAiKey = try container.decodeIfPresent(String.self, forKey: .openAiKey)
        self.ocpApimSubscriptionKey = try container.decodeIfPresent(String.self, forKey: .ocpApimSubscriptionKey)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.deployments = try container.decodeIfPresent([AzureOpenAiDeployment].self, forKey: .deployments)
        self.openAiEndpoint = try container.decodeIfPresent(String.self, forKey: .openAiEndpoint)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.provider, forKey: .provider)
        try container.encodeIfPresent(self.region, forKey: .region)
        try container.encodeIfPresent(self.models, forKey: .models)
        try container.encodeIfPresent(self.openAiKey, forKey: .openAiKey)
        try container.encodeIfPresent(self.ocpApimSubscriptionKey, forKey: .ocpApimSubscriptionKey)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.deployments, forKey: .deployments)
        try container.encodeIfPresent(self.openAiEndpoint, forKey: .openAiEndpoint)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case provider
        case region
        case models
        case openAiKey = "openAIKey"
        case ocpApimSubscriptionKey
        case name
        case deployments
        case openAiEndpoint = "openAIEndpoint"
    }
}