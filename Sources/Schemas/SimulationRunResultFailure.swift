import Foundation

public struct SimulationRunResultFailure: Codable, Hashable, Sendable {
    public let simulationRunItemId: String
    public let simulationId: String?
    public let iterationNumber: Double
    public let reason: SimulationRunResultFailureReason
    /// Human-readable explanation without raw errors, transcripts or evaluation content.
    public let explanation: String
    /// Zero-based indices in results.evaluations of failed required checks.
    public let failedEvaluationIndices: [Double]?
    /// Latency metrics that failed required checks.
    public let failedLatencyMetrics: [String]?
    /// Zero-based indices in results.latencyEvaluations.
    public let failedLatencyIndices: [Double]?
    /// Zero-based indices of failed required replay metric checks.
    public let failedTranscriptEvaluationIndices: [Double]?
    /// Zero-based indices of required replay key values without an exact match.
    public let failedKeyValueIndices: [Double]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        simulationRunItemId: String,
        simulationId: String? = nil,
        iterationNumber: Double,
        reason: SimulationRunResultFailureReason,
        explanation: String,
        failedEvaluationIndices: [Double]? = nil,
        failedLatencyMetrics: [String]? = nil,
        failedLatencyIndices: [Double]? = nil,
        failedTranscriptEvaluationIndices: [Double]? = nil,
        failedKeyValueIndices: [Double]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.simulationRunItemId = simulationRunItemId
        self.simulationId = simulationId
        self.iterationNumber = iterationNumber
        self.reason = reason
        self.explanation = explanation
        self.failedEvaluationIndices = failedEvaluationIndices
        self.failedLatencyMetrics = failedLatencyMetrics
        self.failedLatencyIndices = failedLatencyIndices
        self.failedTranscriptEvaluationIndices = failedTranscriptEvaluationIndices
        self.failedKeyValueIndices = failedKeyValueIndices
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.simulationRunItemId = try container.decode(String.self, forKey: .simulationRunItemId)
        self.simulationId = try container.decodeIfPresent(String.self, forKey: .simulationId)
        self.iterationNumber = try container.decode(Double.self, forKey: .iterationNumber)
        self.reason = try container.decode(SimulationRunResultFailureReason.self, forKey: .reason)
        self.explanation = try container.decode(String.self, forKey: .explanation)
        self.failedEvaluationIndices = try container.decodeIfPresent([Double].self, forKey: .failedEvaluationIndices)
        self.failedLatencyMetrics = try container.decodeIfPresent([String].self, forKey: .failedLatencyMetrics)
        self.failedLatencyIndices = try container.decodeIfPresent([Double].self, forKey: .failedLatencyIndices)
        self.failedTranscriptEvaluationIndices = try container.decodeIfPresent([Double].self, forKey: .failedTranscriptEvaluationIndices)
        self.failedKeyValueIndices = try container.decodeIfPresent([Double].self, forKey: .failedKeyValueIndices)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.simulationRunItemId, forKey: .simulationRunItemId)
        try container.encodeIfPresent(self.simulationId, forKey: .simulationId)
        try container.encode(self.iterationNumber, forKey: .iterationNumber)
        try container.encode(self.reason, forKey: .reason)
        try container.encode(self.explanation, forKey: .explanation)
        try container.encodeIfPresent(self.failedEvaluationIndices, forKey: .failedEvaluationIndices)
        try container.encodeIfPresent(self.failedLatencyMetrics, forKey: .failedLatencyMetrics)
        try container.encodeIfPresent(self.failedLatencyIndices, forKey: .failedLatencyIndices)
        try container.encodeIfPresent(self.failedTranscriptEvaluationIndices, forKey: .failedTranscriptEvaluationIndices)
        try container.encodeIfPresent(self.failedKeyValueIndices, forKey: .failedKeyValueIndices)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case simulationRunItemId
        case simulationId
        case iterationNumber
        case reason
        case explanation
        case failedEvaluationIndices
        case failedLatencyMetrics
        case failedLatencyIndices
        case failedTranscriptEvaluationIndices
        case failedKeyValueIndices
    }
}