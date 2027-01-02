import Foundation

/// Controls retry behavior for failed server requests, including strategy, maximum retries, base delay, and status codes excluded from retries.
public struct BackoffPlan: Codable, Hashable, Sendable {
    /// This is the type of backoff plan to use. Defaults to fixed.
    /// 
    /// @default fixed
    public let type: Nullable<BackoffPlanType>?
    /// Maximum number of retries after the initial request. For example, `3` sends the request up to 4 times. A value of `0` sends it once, with no retries. Fractions are rounded down. Defaults to 0.
    public let maxRetries: Int
    /// Base delay in seconds. For fixed backoff, this is the delay between retries. For exponential backoff, this is the initial delay.
    public let baseDelaySeconds: Double
    /// HTTP status codes that should not trigger a retry. By default, any non-2xx status code not listed here can be retried.
    public let excludedStatusCodes: [[String: JSONValue]]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        type: Nullable<BackoffPlanType>? = nil,
        maxRetries: Int,
        baseDelaySeconds: Double,
        excludedStatusCodes: [[String: JSONValue]]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.type = type
        self.maxRetries = maxRetries
        self.baseDelaySeconds = baseDelaySeconds
        self.excludedStatusCodes = excludedStatusCodes
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.decodeNullableIfPresent(BackoffPlanType.self, forKey: .type)
        self.maxRetries = try container.decode(Int.self, forKey: .maxRetries)
        self.baseDelaySeconds = try container.decode(Double.self, forKey: .baseDelaySeconds)
        self.excludedStatusCodes = try container.decodeIfPresent([[String: JSONValue]].self, forKey: .excludedStatusCodes)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.type, forKey: .type)
        try container.encode(self.maxRetries, forKey: .maxRetries)
        try container.encode(self.baseDelaySeconds, forKey: .baseDelaySeconds)
        try container.encodeIfPresent(self.excludedStatusCodes, forKey: .excludedStatusCodes)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
        case maxRetries
        case baseDelaySeconds
        case excludedStatusCodes
    }
}