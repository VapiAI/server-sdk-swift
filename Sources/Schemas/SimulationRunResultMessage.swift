import Foundation

public struct SimulationRunResultMessage: Codable, Hashable, Sendable {
    /// This is the phone number that the message is associated with.
    public let phoneNumber: SimulationRunResultMessagePhoneNumber?
    /// This is the version label (e.g. `v3`) of the assistant the call was
    /// configured with. `null` for inline assistants, squad/workflow calls,
    /// pre-resolution assistant-request messages, and orgs not on
    /// assistant versioning.
    public let assistantVersion: Nullable<String>?
    public let type: SimulationRunResultMessageType
    public let runId: String
    public let isSimulation: Bool
    /// Individual cancellations take precedence over failures, matching the parent run. Inspect itemCounts.failed even when canceled.
    public let status: SimulationRunResultMessageStatus
    /// Milliseconds from queueing to completion, including evaluation.
    public let durationMs: Double
    public let itemCounts: SimulationRunResultCounts
    /// Up to 100 failed iterations, ordered by run item ID.
    public let failures: [SimulationRunResultFailure]
    /// True when failure details were unavailable or exceeded 100 items or 10 entries per check list. Page through GET /eval/simulation/run/{id}/item?status=failed&limit=100&page=1 for full results.
    public let failuresTruncated: Bool
    /// This is the timestamp of the message.
    public let timestamp: Double?
    /// This is the call that the message is associated with.
    public let call: Call?
    /// This is the customer that the message is associated with.
    public let customer: CreateCustomerDto?
    /// This is the assistant that the message is associated with.
    public let assistant: CreateAssistantDto?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        phoneNumber: SimulationRunResultMessagePhoneNumber? = nil,
        assistantVersion: Nullable<String>? = nil,
        type: SimulationRunResultMessageType,
        runId: String,
        isSimulation: Bool,
        status: SimulationRunResultMessageStatus,
        durationMs: Double,
        itemCounts: SimulationRunResultCounts,
        failures: [SimulationRunResultFailure],
        failuresTruncated: Bool,
        timestamp: Double? = nil,
        call: Call? = nil,
        customer: CreateCustomerDto? = nil,
        assistant: CreateAssistantDto? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.phoneNumber = phoneNumber
        self.assistantVersion = assistantVersion
        self.type = type
        self.runId = runId
        self.isSimulation = isSimulation
        self.status = status
        self.durationMs = durationMs
        self.itemCounts = itemCounts
        self.failures = failures
        self.failuresTruncated = failuresTruncated
        self.timestamp = timestamp
        self.call = call
        self.customer = customer
        self.assistant = assistant
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.phoneNumber = try container.decodeIfPresent(SimulationRunResultMessagePhoneNumber.self, forKey: .phoneNumber)
        self.assistantVersion = try container.decodeNullableIfPresent(String.self, forKey: .assistantVersion)
        self.type = try container.decode(SimulationRunResultMessageType.self, forKey: .type)
        self.runId = try container.decode(String.self, forKey: .runId)
        self.isSimulation = try container.decode(Bool.self, forKey: .isSimulation)
        self.status = try container.decode(SimulationRunResultMessageStatus.self, forKey: .status)
        self.durationMs = try container.decode(Double.self, forKey: .durationMs)
        self.itemCounts = try container.decode(SimulationRunResultCounts.self, forKey: .itemCounts)
        self.failures = try container.decode([SimulationRunResultFailure].self, forKey: .failures)
        self.failuresTruncated = try container.decode(Bool.self, forKey: .failuresTruncated)
        self.timestamp = try container.decodeIfPresent(Double.self, forKey: .timestamp)
        self.call = try container.decodeIfPresent(Call.self, forKey: .call)
        self.customer = try container.decodeIfPresent(CreateCustomerDto.self, forKey: .customer)
        self.assistant = try container.decodeIfPresent(CreateAssistantDto.self, forKey: .assistant)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.phoneNumber, forKey: .phoneNumber)
        try container.encodeNullableIfPresent(self.assistantVersion, forKey: .assistantVersion)
        try container.encode(self.type, forKey: .type)
        try container.encode(self.runId, forKey: .runId)
        try container.encode(self.isSimulation, forKey: .isSimulation)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.durationMs, forKey: .durationMs)
        try container.encode(self.itemCounts, forKey: .itemCounts)
        try container.encode(self.failures, forKey: .failures)
        try container.encode(self.failuresTruncated, forKey: .failuresTruncated)
        try container.encodeIfPresent(self.timestamp, forKey: .timestamp)
        try container.encodeIfPresent(self.call, forKey: .call)
        try container.encodeIfPresent(self.customer, forKey: .customer)
        try container.encodeIfPresent(self.assistant, forKey: .assistant)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case phoneNumber
        case assistantVersion
        case type
        case runId
        case isSimulation
        case status
        case durationMs
        case itemCounts
        case failures
        case failuresTruncated
        case timestamp
        case call
        case customer
        case assistant
    }
}