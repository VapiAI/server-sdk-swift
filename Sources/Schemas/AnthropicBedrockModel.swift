import Foundation

/// Configuration for generating assistant responses with Anthropic models through Amazon Bedrock, including model, prompts, tools, knowledge-base access, reasoning, and generation settings.
public struct AnthropicBedrockModel: Codable, Hashable, Sendable {
    /// This is the starting state for the conversation.
    public let messages: [OpenAiMessage]?
    /// These are the tools that the assistant can use during the call. To use existing tools, use `toolIds`.
    /// 
    /// Both `tools` and `toolIds` can be used together.
    public let tools: [AnthropicBedrockModelToolsItem]?
    /// These are the tools that the assistant can use during the call. To use transient tools, use `tools`.
    /// 
    /// Both `tools` and `toolIds` can be used together.
    public let toolIds: [String]?
    /// These are version-pinned references to tools. Each entry pins a specific
    /// version of a tool by `(toolId, version)`. When the same `toolId` appears
    /// in both `toolIds` and `toolRefs[]`, the `toolRefs` pin wins (the
    /// `toolIds` entry is dropped at write time).
    public let toolRefs: [ToolRef]?
    /// [BETA] Skills are in private beta, by invite only. See the
    /// [Skills guide](https://docs.vapi.ai/assistants/skills).
    /// 
    /// These are the skills the assistant can load during the call. Each id
    /// follows the skill's latest version. To pin a version, use `skillRefs`;
    /// a skill in both lists keeps only its pin. An assistant can have at most
    /// 20 skills.
    /// 
    /// Skills are meant for saved assistants: attach them to a saved assistant
    /// and reference it by `assistantId`. An inline (transient) assistant on
    /// `POST /call` skips the checks a save runs, such as the 20-skill cap,
    /// duplicate pins and the versioning a pin needs, so pass a saved
    /// assistant there too. Configurations stored to run later (saved squads,
    /// scheduled and batch calls, campaigns, sessions and similar) refuse
    /// skills with a 400 in any assistant model they hold.
    public let skillIds: Nullable<[String]>?
    /// [BETA] Skills are in private beta, by invite only. See the
    /// [Skills guide](https://docs.vapi.ai/assistants/skills).
    /// 
    /// These are version-pinned references to skills. Each entry pins a specific
    /// version of a skill by `(skillId, version)`, and each skill can be pinned
    /// once. A new pin needs assistant versioning on for the organization. When
    /// a skill is in both `skillIds` and `skillRefs`, the pin wins.
    /// 
    /// Where skills can be attached is described on `skillIds`.
    public let skillRefs: Nullable<[SkillRef]>?
    /// These are the options for the knowledge base.
    public let knowledgeBase: CreateCustomKnowledgeBaseDto?
    /// The specific Anthropic/Claude model that will be used via Bedrock.
    public let model: AnthropicBedrockModelModel
    /// At most one same-provider Bedrock fallback model, tried if the primary fails. Cannot be combined with thinking in this release. Resolution uses the call's Bedrock credential region (or ANTHROPIC_BEDROCK_AWS_REGION). Names with no inference profile in that region are skipped and warned, never remapped to US or global. On Vapi EU, fallback names without an EU inference profile are rejected at write time.
    public let fallbackModels: [AnthropicBedrockModelFallbackModelsItem]?
    /// Reasoning effort for claude-haiku-5-5. `none` turns thinking off. `low` to `max`
    /// use adaptive thinking at that effort; higher effort can add latency before the
    /// model speaks. Unset means `none`. Rejected for every other model.
    public let reasoningEffort: AnthropicBedrockModelReasoningEffort?
    /// Optional configuration for Anthropic's thinking feature.
    /// Only applicable for models that support a thinking budget.
    /// Set maxTokens greater than thinking.budgetTokens; the default cap is too small.
    public let thinking: AnthropicThinkingConfig?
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
        tools: [AnthropicBedrockModelToolsItem]? = nil,
        toolIds: [String]? = nil,
        toolRefs: [ToolRef]? = nil,
        skillIds: Nullable<[String]>? = nil,
        skillRefs: Nullable<[SkillRef]>? = nil,
        knowledgeBase: CreateCustomKnowledgeBaseDto? = nil,
        model: AnthropicBedrockModelModel,
        fallbackModels: [AnthropicBedrockModelFallbackModelsItem]? = nil,
        reasoningEffort: AnthropicBedrockModelReasoningEffort? = nil,
        thinking: AnthropicThinkingConfig? = nil,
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
        self.skillIds = skillIds
        self.skillRefs = skillRefs
        self.knowledgeBase = knowledgeBase
        self.model = model
        self.fallbackModels = fallbackModels
        self.reasoningEffort = reasoningEffort
        self.thinking = thinking
        self.temperature = temperature
        self.maxTokens = maxTokens
        self.emotionRecognitionEnabled = emotionRecognitionEnabled
        self.numFastTurns = numFastTurns
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.messages = try container.decodeIfPresent([OpenAiMessage].self, forKey: .messages)
        self.tools = try container.decodeIfPresent([AnthropicBedrockModelToolsItem].self, forKey: .tools)
        self.toolIds = try container.decodeIfPresent([String].self, forKey: .toolIds)
        self.toolRefs = try container.decodeIfPresent([ToolRef].self, forKey: .toolRefs)
        self.skillIds = try container.decodeNullableIfPresent([String].self, forKey: .skillIds)
        self.skillRefs = try container.decodeNullableIfPresent([SkillRef].self, forKey: .skillRefs)
        self.knowledgeBase = try container.decodeIfPresent(CreateCustomKnowledgeBaseDto.self, forKey: .knowledgeBase)
        self.model = try container.decode(AnthropicBedrockModelModel.self, forKey: .model)
        self.fallbackModels = try container.decodeIfPresent([AnthropicBedrockModelFallbackModelsItem].self, forKey: .fallbackModels)
        self.reasoningEffort = try container.decodeIfPresent(AnthropicBedrockModelReasoningEffort.self, forKey: .reasoningEffort)
        self.thinking = try container.decodeIfPresent(AnthropicThinkingConfig.self, forKey: .thinking)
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
        try container.encodeNullableIfPresent(self.skillIds, forKey: .skillIds)
        try container.encodeNullableIfPresent(self.skillRefs, forKey: .skillRefs)
        try container.encodeIfPresent(self.knowledgeBase, forKey: .knowledgeBase)
        try container.encode(self.model, forKey: .model)
        try container.encodeIfPresent(self.fallbackModels, forKey: .fallbackModels)
        try container.encodeIfPresent(self.reasoningEffort, forKey: .reasoningEffort)
        try container.encodeIfPresent(self.thinking, forKey: .thinking)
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
        case skillIds
        case skillRefs
        case knowledgeBase
        case model
        case fallbackModels
        case reasoningEffort
        case thinking
        case temperature
        case maxTokens
        case emotionRecognitionEnabled
        case numFastTurns
    }
}