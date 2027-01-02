import Foundation

public struct GptLiveToolLatency: Codable, Hashable, Sendable {
    public let outcome: GptLiveToolLatencyOutcome
    public let id: String
    public let durationMs: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        outcome: GptLiveToolLatencyOutcome,
        id: String,
        durationMs: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.outcome = outcome
        self.id = id
        self.durationMs = durationMs
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.outcome = try container.decode(GptLiveToolLatencyOutcome.self, forKey: .outcome)
        self.id = try container.decode(String.self, forKey: .id)
        self.durationMs = try container.decodeIfPresent(Double.self, forKey: .durationMs)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.outcome, forKey: .outcome)
        try container.encode(self.id, forKey: .id)
        try container.encodeIfPresent(self.durationMs, forKey: .durationMs)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case outcome
        case id
        case durationMs
    }
}