import Foundation

/// Configuration for generating assistant responses with OpenAI, including model selection, fallback models, prompts, tools, prompt caching, and generation settings.
public struct OpenAiModel: Codable, Hashable, Sendable {
    /// This is the starting state for the conversation.
    public let messages: [OpenAiMessage]?
    /// These are the tools that the assistant can use during the call. To use existing tools, use `toolIds`.
    /// 
    /// Both `tools` and `toolIds` can be used together.
    public let tools: [OpenAiModelToolsItem]?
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
    /// Configuration for the GPT-Live speaker.
    public let speaker: OpenAiSpeaker?
    /// Opt-in for GPT-Live 1.1 and 1.2. Decide whether to end the call after a spoken farewell.
    public let postGoodbyeEndCallPlan: PostGoodbyeEndCallPlan?
    /// Configuration for the reasoner supporting the GPT-Live speaker.
    public let reasoner: OpenAiReasoner?
    /// This is the OpenAI model that will be used.
    /// For GPT-Live configuration and supported settings, see https://docs.vapi.ai/gpt-live/overview.
    /// 
    /// When using Vapi OpenAI or your own Azure Credentials, you have the option to specify the region for the selected model. This shouldn't be specified unless you have a specific reason to do so. Vapi will automatically find the fastest region that make sense.
    /// This is helpful when you are required to comply with Data Residency rules. Learn more about Azure regions here https://azure.microsoft.com/en-us/explore/global-infrastructure/data-residency/.
    /// 
    /// @default undefined
    public let model: OpenAiModelModel
    /// These are the fallback models that will be used if the primary model fails. This shouldn't be specified unless you have a specific reason to do so. Vapi will automatically find the fastest fallbacks that make sense.
    public let fallbackModels: [OpenAiModelFallbackModelsItem]?
    /// Azure OpenAI doesn't support `maxLength` right now https://learn.microsoft.com/en-us/azure/ai-services/openai/how-to/structured-outputs?tabs=python-secure%2Cdotnet-entra-id&pivots=programming-language-csharp#unsupported-type-specific-keywords. Need to strip.
    /// 
    /// - `strip-parameters-with-unsupported-validation` will strip parameters with unsupported validation.
    /// - `strip-unsupported-validation` will keep the parameters but strip unsupported validation.
    /// 
    /// @default `strip-unsupported-validation`
    public let toolStrictCompatibilityMode: OpenAiModelToolStrictCompatibilityMode?
    /// This controls the prompt cache retention policy for models that support extended caching (GPT-4.1, GPT-5 series).
    /// 
    /// - `in_memory`: Default behavior, cache retained in GPU memory only
    /// - `24h`: Extended caching, keeps cached prefixes active for up to 24 hours by offloading to GPU-local storage
    /// 
    /// Only applies to models: gpt-5.6-sol, gpt-5.6-terra, gpt-5.6-luna, gpt-5.5, chat-latest, gpt-5.4, gpt-5.4-mini, gpt-5.4-nano, gpt-5.2, gpt-5.1, gpt-5.1-codex, gpt-5.1-codex-mini, gpt-5.1-chat-latest, gpt-5, gpt-5-codex, gpt-4.1
    /// 
    /// @default undefined (uses API default which is 'in_memory')
    public let promptCacheRetention: OpenAiModelPromptCacheRetention?
    /// This is the prompt cache key for models that support extended caching (GPT-4.1, GPT-5 series).
    /// 
    /// Providing a cache key allows you to share cached prefixes across requests.
    /// 
    /// @default undefined
    public let promptCacheKey: String?
    /// This is the OpenAI service tier to request.
    /// 
    /// - `fast`: requests Fast mode, which gives faster responses at a higher per-token rate. How much faster depends on the model.
    /// - `priority`: the old name for `fast`, accepted and billed the same.
    /// - `default`: standard processing.
    /// - `auto`: the default when unset. On Vapi's OpenAI keys this is standard processing; on your own OpenAI key, OpenAI applies your project's default tier.
    /// 
    /// OpenAI sets Fast mode rates per model, and they are not a fixed multiple of the standard rates. Vapi bills them only when OpenAI reports that it served the request in Fast mode. Otherwise the request is billed at standard rates, for example when Fast mode isn't available for the model on Vapi, OpenAI downgrades the request, or the request runs on Azure OpenAI.
    /// 
    /// Supported models and their Fast mode rates: https://docs.vapi.ai/providers/model/openai
    public let serviceTier: OpenAiModelServiceTier?
    /// Reasoning effort for reasoning-capable OpenAI models.
    /// For `gpt-realtime-2`: forwarded to V2 stream's session.update as `reasoning.effort`.
    /// For non-realtime OpenAI models, model-aware validation limits newly public
    /// values while preserving the existing four-value storage contract.
    public let reasoningEffort: OpenAiModelReasoningEffort?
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
        tools: [OpenAiModelToolsItem]? = nil,
        toolIds: [String]? = nil,
        toolRefs: [ToolRef]? = nil,
        skillIds: Nullable<[String]>? = nil,
        skillRefs: Nullable<[SkillRef]>? = nil,
        knowledgeBase: CreateCustomKnowledgeBaseDto? = nil,
        speaker: OpenAiSpeaker? = nil,
        postGoodbyeEndCallPlan: PostGoodbyeEndCallPlan? = nil,
        reasoner: OpenAiReasoner? = nil,
        model: OpenAiModelModel,
        fallbackModels: [OpenAiModelFallbackModelsItem]? = nil,
        toolStrictCompatibilityMode: OpenAiModelToolStrictCompatibilityMode? = nil,
        promptCacheRetention: OpenAiModelPromptCacheRetention? = nil,
        promptCacheKey: String? = nil,
        serviceTier: OpenAiModelServiceTier? = nil,
        reasoningEffort: OpenAiModelReasoningEffort? = nil,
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
        self.speaker = speaker
        self.postGoodbyeEndCallPlan = postGoodbyeEndCallPlan
        self.reasoner = reasoner
        self.model = model
        self.fallbackModels = fallbackModels
        self.toolStrictCompatibilityMode = toolStrictCompatibilityMode
        self.promptCacheRetention = promptCacheRetention
        self.promptCacheKey = promptCacheKey
        self.serviceTier = serviceTier
        self.reasoningEffort = reasoningEffort
        self.temperature = temperature
        self.maxTokens = maxTokens
        self.emotionRecognitionEnabled = emotionRecognitionEnabled
        self.numFastTurns = numFastTurns
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.messages = try container.decodeIfPresent([OpenAiMessage].self, forKey: .messages)
        self.tools = try container.decodeIfPresent([OpenAiModelToolsItem].self, forKey: .tools)
        self.toolIds = try container.decodeIfPresent([String].self, forKey: .toolIds)
        self.toolRefs = try container.decodeIfPresent([ToolRef].self, forKey: .toolRefs)
        self.skillIds = try container.decodeNullableIfPresent([String].self, forKey: .skillIds)
        self.skillRefs = try container.decodeNullableIfPresent([SkillRef].self, forKey: .skillRefs)
        self.knowledgeBase = try container.decodeIfPresent(CreateCustomKnowledgeBaseDto.self, forKey: .knowledgeBase)
        self.speaker = try container.decodeIfPresent(OpenAiSpeaker.self, forKey: .speaker)
        self.postGoodbyeEndCallPlan = try container.decodeIfPresent(PostGoodbyeEndCallPlan.self, forKey: .postGoodbyeEndCallPlan)
        self.reasoner = try container.decodeIfPresent(OpenAiReasoner.self, forKey: .reasoner)
        self.model = try container.decode(OpenAiModelModel.self, forKey: .model)
        self.fallbackModels = try container.decodeIfPresent([OpenAiModelFallbackModelsItem].self, forKey: .fallbackModels)
        self.toolStrictCompatibilityMode = try container.decodeIfPresent(OpenAiModelToolStrictCompatibilityMode.self, forKey: .toolStrictCompatibilityMode)
        self.promptCacheRetention = try container.decodeIfPresent(OpenAiModelPromptCacheRetention.self, forKey: .promptCacheRetention)
        self.promptCacheKey = try container.decodeIfPresent(String.self, forKey: .promptCacheKey)
        self.serviceTier = try container.decodeIfPresent(OpenAiModelServiceTier.self, forKey: .serviceTier)
        self.reasoningEffort = try container.decodeIfPresent(OpenAiModelReasoningEffort.self, forKey: .reasoningEffort)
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
        try container.encodeIfPresent(self.speaker, forKey: .speaker)
        try container.encodeIfPresent(self.postGoodbyeEndCallPlan, forKey: .postGoodbyeEndCallPlan)
        try container.encodeIfPresent(self.reasoner, forKey: .reasoner)
        try container.encode(self.model, forKey: .model)
        try container.encodeIfPresent(self.fallbackModels, forKey: .fallbackModels)
        try container.encodeIfPresent(self.toolStrictCompatibilityMode, forKey: .toolStrictCompatibilityMode)
        try container.encodeIfPresent(self.promptCacheRetention, forKey: .promptCacheRetention)
        try container.encodeIfPresent(self.promptCacheKey, forKey: .promptCacheKey)
        try container.encodeIfPresent(self.serviceTier, forKey: .serviceTier)
        try container.encodeIfPresent(self.reasoningEffort, forKey: .reasoningEffort)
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
        case speaker
        case postGoodbyeEndCallPlan
        case reasoner
        case model
        case fallbackModels
        case toolStrictCompatibilityMode
        case promptCacheRetention
        case promptCacheKey
        case serviceTier
        case reasoningEffort
        case temperature
        case maxTokens
        case emotionRecognitionEnabled
        case numFastTurns
    }
}