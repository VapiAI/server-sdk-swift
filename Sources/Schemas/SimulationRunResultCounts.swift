import Foundation

public struct SimulationRunResultCounts: Codable, Hashable, Sendable {
    /// All iterations in the run.
    public let total: Double
    public let passed: Double
    /// Includes grading and execution failures.
    public let failed: Double
    public let canceled: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        total: Double,
        passed: Double,
        failed: Double,
        canceled: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.total = total
        self.passed = passed
        self.failed = failed
        self.canceled = canceled
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.total = try container.decode(Double.self, forKey: .total)
        self.passed = try container.decode(Double.self, forKey: .passed)
        self.failed = try container.decode(Double.self, forKey: .failed)
        self.canceled = try container.decode(Double.self, forKey: .canceled)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.total, forKey: .total)
        try container.encode(self.passed, forKey: .passed)
        try container.encode(self.failed, forKey: .failed)
        try container.encode(self.canceled, forKey: .canceled)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case total
        case passed
        case failed
        case canceled
    }
}