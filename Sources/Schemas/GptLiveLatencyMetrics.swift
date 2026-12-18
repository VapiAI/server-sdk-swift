import Foundation

public struct GptLiveLatencyMetrics: Codable, Hashable, Sendable {
    public let unmatchedHandoffs: [GptLiveHandoffLatency]
    public let handoffLatencyAverage: Double?
    public let reasonerStepLatencyAverage: Double?
    public let toolLatencyAverage: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        unmatchedHandoffs: [GptLiveHandoffLatency],
        handoffLatencyAverage: Double? = nil,
        reasonerStepLatencyAverage: Double? = nil,
        toolLatencyAverage: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.unmatchedHandoffs = unmatchedHandoffs
        self.handoffLatencyAverage = handoffLatencyAverage
        self.reasonerStepLatencyAverage = reasonerStepLatencyAverage
        self.toolLatencyAverage = toolLatencyAverage
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.unmatchedHandoffs = try container.decode([GptLiveHandoffLatency].self, forKey: .unmatchedHandoffs)
        self.handoffLatencyAverage = try container.decodeIfPresent(Double.self, forKey: .handoffLatencyAverage)
        self.reasonerStepLatencyAverage = try container.decodeIfPresent(Double.self, forKey: .reasonerStepLatencyAverage)
        self.toolLatencyAverage = try container.decodeIfPresent(Double.self, forKey: .toolLatencyAverage)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.unmatchedHandoffs, forKey: .unmatchedHandoffs)
        try container.encodeIfPresent(self.handoffLatencyAverage, forKey: .handoffLatencyAverage)
        try container.encodeIfPresent(self.reasonerStepLatencyAverage, forKey: .reasonerStepLatencyAverage)
        try container.encodeIfPresent(self.toolLatencyAverage, forKey: .toolLatencyAverage)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case unmatchedHandoffs
        case handoffLatencyAverage
        case reasonerStepLatencyAverage
        case toolLatencyAverage
    }
}