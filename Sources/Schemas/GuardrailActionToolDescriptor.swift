import Foundation

public struct GuardrailActionToolDescriptor: Codable, Hashable, Sendable {
    /// Existing saved tool; never an automatically provisioned tool.
    public let id: String
    /// Authenticated owner, also used to scope dashboard caches.
    public let orgId: String
    /// Saved display name, function name, or built-in type as fallback.
    public let name: String
    /// Tool variants supported by guardrail execution.
    public let type: GuardrailActionToolDescriptorType
    /// Normalized invocation schema; SMS presets remain defined for references and are marked read-only.
    public let parameters: GuardrailArgumentSchema
    /// Read-only SMS recipient/message presets. Credentials and sender settings are excluded.
    public let inheritedArguments: [String: JSONValue]
    /// Optional direct API header inputs with declared types and optionality; preset literals are excluded.
    public let headerParameters: GuardrailArgumentSchema?
    /// Names the API URL and header templates reference. An action can set them to override the call's own values; none is required, since the call context or a Liquid default can fill them. Direct header inputs are described separately.
    public let variableNames: [String]
    /// Argument names an action cannot set on this tool, which save or the runtime refuse: static parameter keys, names the dispatcher would send unencrypted under an encrypted path, body fields left out of the inputs and the keys of objects the body builds, bot_say, and schema fields the transfer runtime folds onto destination. A saved action holding one must drop it. Omitted when there are none.
    public let refusedArgumentNames: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        orgId: String,
        name: String,
        type: GuardrailActionToolDescriptorType,
        parameters: GuardrailArgumentSchema,
        inheritedArguments: [String: JSONValue],
        headerParameters: GuardrailArgumentSchema? = nil,
        variableNames: [String],
        refusedArgumentNames: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.orgId = orgId
        self.name = name
        self.type = type
        self.parameters = parameters
        self.inheritedArguments = inheritedArguments
        self.headerParameters = headerParameters
        self.variableNames = variableNames
        self.refusedArgumentNames = refusedArgumentNames
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.orgId = try container.decode(String.self, forKey: .orgId)
        self.name = try container.decode(String.self, forKey: .name)
        self.type = try container.decode(GuardrailActionToolDescriptorType.self, forKey: .type)
        self.parameters = try container.decode(GuardrailArgumentSchema.self, forKey: .parameters)
        self.inheritedArguments = try container.decode([String: JSONValue].self, forKey: .inheritedArguments)
        self.headerParameters = try container.decodeIfPresent(GuardrailArgumentSchema.self, forKey: .headerParameters)
        self.variableNames = try container.decode([String].self, forKey: .variableNames)
        self.refusedArgumentNames = try container.decodeIfPresent([String].self, forKey: .refusedArgumentNames)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.orgId, forKey: .orgId)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.type, forKey: .type)
        try container.encode(self.parameters, forKey: .parameters)
        try container.encode(self.inheritedArguments, forKey: .inheritedArguments)
        try container.encodeIfPresent(self.headerParameters, forKey: .headerParameters)
        try container.encode(self.variableNames, forKey: .variableNames)
        try container.encodeIfPresent(self.refusedArgumentNames, forKey: .refusedArgumentNames)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case orgId
        case name
        case type
        case parameters
        case inheritedArguments
        case headerParameters
        case variableNames
        case refusedArgumentNames
    }
}