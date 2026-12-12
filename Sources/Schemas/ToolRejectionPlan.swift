import Foundation

/// Conditions evaluated to determine whether a requested tool call should be rejected.
public struct ToolRejectionPlan: Codable, Hashable, Sendable {
    /// This is the list of conditions that must be evaluated.
    /// 
    /// Usage:
    /// - If all conditions match (AND logic), the tool call is rejected.
    /// - For OR logic at the top level, use a single 'group' condition with operator: 'OR'.
    /// 
    /// @default [] - Empty array means tool always executes
    public let conditions: [ToolRejectionPlanConditionsItem]?
    /// This is the message sent to the model as the tool result when this plan rejects a tool call.
    /// 
    /// If not set, the model receives "Tool call rejected based on configured rejection plan".
    /// The text is sent as written; it is not rendered as a template.
    /// Takes effect only for orgs with the `enable-tool-rejection-custom-message` flag on.
    /// Do not put secrets here: it is sent to the model and logged.
    public let message: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        conditions: [ToolRejectionPlanConditionsItem]? = nil,
        message: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.conditions = conditions
        self.message = message
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.conditions = try container.decodeIfPresent([ToolRejectionPlanConditionsItem].self, forKey: .conditions)
        self.message = try container.decodeIfPresent(String.self, forKey: .message)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.conditions, forKey: .conditions)
        try container.encodeIfPresent(self.message, forKey: .message)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case conditions
        case message
    }
}