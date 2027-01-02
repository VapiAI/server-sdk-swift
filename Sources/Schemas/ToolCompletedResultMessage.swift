import Foundation

public struct ToolCompletedResultMessage: Codable, Hashable, Sendable {
    /// The result of the tool call. Usually text, but a JSON value returned by your server is passed through unchanged.
    public let result: ToolCompletedResultMessageResult
    /// The role of the tool call result in the conversation.
    public let role: String
    /// The ID of the tool call.
    public let toolCallId: String
    /// The name of the tool that returned the result.
    public let name: String
    /// The timestamp when the message was sent.
    public let time: Double
    /// The number of seconds from the start of the conversation.
    public let secondsFromStart: Double
    /// The metadata for the tool call result.
    public let metadata: [String: JSONValue]?
    /// Warnings raised for this tool call result, e.g. when the response is
    /// larger than recommended for voice AI context windows.
    public let warnings: [ToolCallResultMessageWarning]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        result: ToolCompletedResultMessageResult,
        role: String,
        toolCallId: String,
        name: String,
        time: Double,
        secondsFromStart: Double,
        metadata: [String: JSONValue]? = nil,
        warnings: [ToolCallResultMessageWarning]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.result = result
        self.role = role
        self.toolCallId = toolCallId
        self.name = name
        self.time = time
        self.secondsFromStart = secondsFromStart
        self.metadata = metadata
        self.warnings = warnings
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.result = try container.decode(ToolCompletedResultMessageResult.self, forKey: .result)
        self.role = try container.decode(String.self, forKey: .role)
        self.toolCallId = try container.decode(String.self, forKey: .toolCallId)
        self.name = try container.decode(String.self, forKey: .name)
        self.time = try container.decode(Double.self, forKey: .time)
        self.secondsFromStart = try container.decode(Double.self, forKey: .secondsFromStart)
        self.metadata = try container.decodeIfPresent([String: JSONValue].self, forKey: .metadata)
        self.warnings = try container.decodeIfPresent([ToolCallResultMessageWarning].self, forKey: .warnings)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.result, forKey: .result)
        try container.encode(self.role, forKey: .role)
        try container.encode(self.toolCallId, forKey: .toolCallId)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.time, forKey: .time)
        try container.encode(self.secondsFromStart, forKey: .secondsFromStart)
        try container.encodeIfPresent(self.metadata, forKey: .metadata)
        try container.encodeIfPresent(self.warnings, forKey: .warnings)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case result
        case role
        case toolCallId
        case name
        case time
        case secondsFromStart
        case metadata
        case warnings
    }
}