import Foundation

/// Configuration for generating assistant responses with Google, including model, prompts, tools, knowledge-base access, realtime settings, and generation settings.
public struct GoogleModel: Codable, Hashable, Sendable {
    /// This is the starting state for the conversation.
    public let messages: [OpenAiMessage]?
    /// These are the tools that the assistant can use during the call. To use existing tools, use `toolIds`.
    /// 
    /// Both `tools` and `toolIds` can be used together.
    public let tools: [GoogleModelToolsItem]?
    /// These are the tools that the assistant can use during the call. To use transient tools, use `tools`.
    /// 
    /// Both `tools` and `toolIds` can be used together.
    public let toolIds: [String]?
    /// These are version-pinned references to tools. Each entry pins a specific
    /// version of a tool by `(toolId, version)`. When the same `toolId` appears
    /// in both `toolIds` and `toolRefs[]`, the `toolRefs` pin wins (the
    /// `toolIds` entry is dropped at write time).
    public let toolRefs: [ToolRef]?
    /// These are the options for the knowledge base.
    public let knowledgeBase: CreateCustomKnowledgeBaseDto?
    /// This is the Google model that will be used.
    public let model: GoogleModelModel
    /// This is the session configuration for the Gemini Flash 2.0 Multimodal Live API.
    /// Only applicable to Gemini Live models.
    public let realtimeConfig: GoogleRealtimeConfig?
    /// This is the temperature that will be used for calls. Default is 0.5.
    public let temperature: Double?
    /// This is the max number of tokens that the assistant will be allowed to generate
    /// in each turn of the conversation. Default is 250.
    /// On gpt-6-luna, claude-haiku-5-5, and claude-sonnet-5-5 no cap is applied
    /// unless you set one. The Claude models send their 128,000-token maximum.
    /// Reasoning uses output tokens, so a small cap can leave the reply empty.
    public let maxTokens: Double?
    /// This determines whether we detect user's emotion while they speak and send it as an additional info to model.
    /// 
    /// Default `false` because the model is usually are good at understanding the user's emotion from text.
    /// 
    /// @default false
    public let emotionRecognitionEnabled: Bool?
    /// This sets how many turns at the start of the conversation to use a smaller, faster model from the same provider before switching to the primary model. Example, gpt-3.5-turbo if provider is openai.
    /// 
    /// Default is 0.
    /// 
    /// @default 0
    public let numFastTurns: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        messages: [OpenAiMessage]? = nil,
        tools: [GoogleModelToolsItem]? = nil,
        toolIds: [String]? = nil,
        toolRefs: [ToolRef]? = nil,
        knowledgeBase: CreateCustomKnowledgeBaseDto? = nil,
        model: GoogleModelModel,
        realtimeConfig: GoogleRealtimeConfig? = nil,
        temperature: Double? = nil,
        maxTokens: Double? = nil,
        emotionRecognitionEnabled: Bool? = nil,
        numFastTurns: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.messages = messages
        self.tools = tools
        self.toolIds = toolIds
        self.toolRefs = toolRefs
        self.knowledgeBase = knowledgeBase
        self.model = model
        self.realtimeConfig = realtimeConfig
        self.temperature = temperature
        self.maxTokens = maxTokens
        self.emotionRecognitionEnabled = emotionRecognitionEnabled
        self.numFastTurns = numFastTurns
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.messages = try container.decodeIfPresent([OpenAiMessage].self, forKey: .messages)
        self.tools = try container.decodeIfPresent([GoogleModelToolsItem].self, forKey: .tools)
        self.toolIds = try container.decodeIfPresent([String].self, forKey: .toolIds)
        self.toolRefs = try container.decodeIfPresent([ToolRef].self, forKey: .toolRefs)
        self.knowledgeBase = try container.decodeIfPresent(CreateCustomKnowledgeBaseDto.self, forKey: .knowledgeBase)
        self.model = try container.decode(GoogleModelModel.self, forKey: .model)
        self.realtimeConfig = try container.decodeIfPresent(GoogleRealtimeConfig.self, forKey: .realtimeConfig)
        self.temperature = try container.decodeIfPresent(Double.self, forKey: .temperature)
        self.maxTokens = try container.decodeIfPresent(Double.self, forKey: .maxTokens)
        self.emotionRecognitionEnabled = try container.decodeIfPresent(Bool.self, forKey: .emotionRecognitionEnabled)
        self.numFastTurns = try container.decodeIfPresent(Double.self, forKey: .numFastTurns)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.messages, forKey: .messages)
        try container.encodeIfPresent(self.tools, forKey: .tools)
        try container.encodeIfPresent(self.toolIds, forKey: .toolIds)
        try container.encodeIfPresent(self.toolRefs, forKey: .toolRefs)
        try container.encodeIfPresent(self.knowledgeBase, forKey: .knowledgeBase)
        try container.encode(self.model, forKey: .model)
        try container.encodeIfPresent(self.realtimeConfig, forKey: .realtimeConfig)
        try container.encodeIfPresent(self.temperature, forKey: .temperature)
        try container.encodeIfPresent(self.maxTokens, forKey: .maxTokens)
        try container.encodeIfPresent(self.emotionRecognitionEnabled, forKey: .emotionRecognitionEnabled)
        try container.encodeIfPresent(self.numFastTurns, forKey: .numFastTurns)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case messages
        case tools
        case toolIds
        case toolRefs
        case knowledgeBase
        case model
        case realtimeConfig
        case temperature
        case maxTokens
        case emotionRecognitionEnabled
        case numFastTurns
    }
}