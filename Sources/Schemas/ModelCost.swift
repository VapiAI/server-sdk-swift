import Foundation

/// Language-model cost for a call, including model, token usage, and amount.
public struct ModelCost: Codable, Hashable, Sendable {
    /// Billable duration in seconds for minute-billed realtime models (GPT-Live and Phonic); omitted for token-billed models.
    public let seconds: Double?
    /// Whether the reported usage is complete. False means the cost reflects missing or partial usage and may understate provider spend. Omitted when the provider integration does not report completeness.
    public let usageComplete: Bool?
    /// This is the model that was used during the call.
    /// 
    /// When the cost is attributed to the configured assistant model, it matches
    /// one of the following:
    /// - `call.assistant.model`,
    /// - `call.assistantId->model`,
    /// - `call.squad[n].assistant.model`,
    /// - `call.squad[n].assistantId->model`,
    /// - `call.squadId->[n].assistant.model`,
    /// - `call.squadId->[n].assistantId->model`.
    /// 
    /// GPT-Live reports the provider-selected model when available, otherwise the
    /// checkpoint requested at session startup. This can differ from the assistant model.
    public let model: [String: JSONValue]
    /// This is the number of prompt tokens used in the call. These should be total prompt tokens used in the call for single assistant calls, while squad calls will have multiple model costs one for each assistant that was used.
    public let promptTokens: Double
    /// This is the number of completion tokens generated in the call. These should be total completion tokens used in the call for single assistant calls, while squad calls will have multiple model costs one for each assistant that was used.
    public let completionTokens: Double
    /// This is the number of cached prompt tokens used in the call. This is only applicable to certain providers (e.g., OpenAI, Azure OpenAI) that support prompt caching. Cached tokens are billed at a discounted rate.
    public let cachedPromptTokens: Double?
    /// This is the number of reasoning tokens generated in the call. This is only applicable to reasoning models (e.g., OpenAI o-series, GPT-5) on providers that report them.
    /// 
    /// This is a **subset of `completionTokens`**, not an addition to it: reasoning tokens are already counted in `completionTokens` and are already billed at the output-token rate. It is reported separately for visibility only and does not affect `cost`.
    public let reasoningTokens: Double?
    /// This is the cost split by OpenAI service tier. It is only set on call costs, and only when OpenAI reported the tier it served for a request that asked for Fast mode.
    /// 
    /// There is one row per reported tier, plus one row without `serviceTier` for usage with no reported tier. The rows add up to the token counts above, and to `cost` within rounding.
    public let serviceTierBreakdown: [ModelCostServiceTierBreakdown]?
    /// This is the cost of the component in USD.
    public let cost: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        seconds: Double? = nil,
        usageComplete: Bool? = nil,
        model: [String: JSONValue],
        promptTokens: Double,
        completionTokens: Double,
        cachedPromptTokens: Double? = nil,
        reasoningTokens: Double? = nil,
        serviceTierBreakdown: [ModelCostServiceTierBreakdown]? = nil,
        cost: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.seconds = seconds
        self.usageComplete = usageComplete
        self.model = model
        self.promptTokens = promptTokens
        self.completionTokens = completionTokens
        self.cachedPromptTokens = cachedPromptTokens
        self.reasoningTokens = reasoningTokens
        self.serviceTierBreakdown = serviceTierBreakdown
        self.cost = cost
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.seconds = try container.decodeIfPresent(Double.self, forKey: .seconds)
        self.usageComplete = try container.decodeIfPresent(Bool.self, forKey: .usageComplete)
        self.model = try container.decode([String: JSONValue].self, forKey: .model)
        self.promptTokens = try container.decode(Double.self, forKey: .promptTokens)
        self.completionTokens = try container.decode(Double.self, forKey: .completionTokens)
        self.cachedPromptTokens = try container.decodeIfPresent(Double.self, forKey: .cachedPromptTokens)
        self.reasoningTokens = try container.decodeIfPresent(Double.self, forKey: .reasoningTokens)
        self.serviceTierBreakdown = try container.decodeIfPresent([ModelCostServiceTierBreakdown].self, forKey: .serviceTierBreakdown)
        self.cost = try container.decode(Double.self, forKey: .cost)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.seconds, forKey: .seconds)
        try container.encodeIfPresent(self.usageComplete, forKey: .usageComplete)
        try container.encode(self.model, forKey: .model)
        try container.encode(self.promptTokens, forKey: .promptTokens)
        try container.encode(self.completionTokens, forKey: .completionTokens)
        try container.encodeIfPresent(self.cachedPromptTokens, forKey: .cachedPromptTokens)
        try container.encodeIfPresent(self.reasoningTokens, forKey: .reasoningTokens)
        try container.encodeIfPresent(self.serviceTierBreakdown, forKey: .serviceTierBreakdown)
        try container.encode(self.cost, forKey: .cost)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case seconds
        case usageComplete
        case model
        case promptTokens
        case completionTokens
        case cachedPromptTokens
        case reasoningTokens
        case serviceTierBreakdown
        case cost
    }
}