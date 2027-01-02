import Foundation

public struct GptLiveReasonerStepLatency: Codable, Hashable, Sendable {
    public let outcome: GptLiveReasonerStepLatencyOutcome
    public let round: Double
    public let attempt: Double
    public let durationMs: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        outcome: GptLiveReasonerStepLatencyOutcome,
        round: Double,
        attempt: Double,
        durationMs: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.outcome = outcome
        self.round = round
        self.attempt = attempt
        self.durationMs = durationMs
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.outcome = try container.decode(GptLiveReasonerStepLatencyOutcome.self, forKey: .outcome)
        self.round = try container.decode(Double.self, forKey: .round)
        self.attempt = try container.decode(Double.self, forKey: .attempt)
        self.durationMs = try container.decodeIfPresent(Double.self, forKey: .durationMs)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.outcome, forKey: .outcome)
        try container.encode(self.round, forKey: .round)
        try container.encode(self.attempt, forKey: .attempt)
        try container.encodeIfPresent(self.durationMs, forKey: .durationMs)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case outcome
        case round
        case attempt
        case durationMs
    }
}