import Foundation

/// Call performance measurements, including per-turn and average provider, endpointing, transport, and interruption metrics.
public struct PerformanceMetrics: Codable, Hashable, Sendable {
    public let gptLive: GptLiveLatencyMetrics?
    /// These are the individual latencies for each turn, in milliseconds, measured on Vapi's servers without network or playback time.
    /// A turn is recorded only when the assistant replies to the user. A first message the assistant speaks first is not recorded; with `assistant-waits-for-user` it is recorded, with `endpointingLatency` 0. A component that was not measured on a turn is 0.
    public let turnLatencies: [TurnLatency]?
    /// This is the average `modelLatency` across `turnLatencies`, in milliseconds.
    /// Turns that recorded 0 because the model latency was not measured are included in the average.
    public let modelLatencyAverage: Double?
    /// This is the average `voiceLatency` across `turnLatencies`, in milliseconds.
    /// Turns that recorded 0 because the voice latency was not measured are included in the average.
    public let voiceLatencyAverage: Double?
    /// This is the average latency for the transcriber.
    public let transcriberLatencyAverage: Double?
    /// This is the average latency for the endpointing.
    public let endpointingLatencyAverage: Double?
    /// This is the average latency for complete turns.
    public let turnLatencyAverage: Double?
    /// This is the average latency for packets received from the transport provider in milliseconds.
    public let fromTransportLatencyAverage: Double?
    /// This is the average latency for packets sent to the transport provider in milliseconds.
    public let toTransportLatencyAverage: Double?
    /// This is the number of times the user was interrupted by the assistant during the call.
    public let numUserInterrupted: Double?
    /// This is the number of times the assistant was interrupted by the user during the call.
    public let numAssistantInterrupted: Double?
    /// This is `true` when the call was recorded with `TurnLatency.unmeasured`, so a turn without that list had every component measured.
    /// Absent on calls recorded before `unmeasured` existed, where a 0 latency may mean either 0ms or "not measured".
    public let turnLatencyUnmeasuredTracked: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        gptLive: GptLiveLatencyMetrics? = nil,
        turnLatencies: [TurnLatency]? = nil,
        modelLatencyAverage: Double? = nil,
        voiceLatencyAverage: Double? = nil,
        transcriberLatencyAverage: Double? = nil,
        endpointingLatencyAverage: Double? = nil,
        turnLatencyAverage: Double? = nil,
        fromTransportLatencyAverage: Double? = nil,
        toTransportLatencyAverage: Double? = nil,
        numUserInterrupted: Double? = nil,
        numAssistantInterrupted: Double? = nil,
        turnLatencyUnmeasuredTracked: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.gptLive = gptLive
        self.turnLatencies = turnLatencies
        self.modelLatencyAverage = modelLatencyAverage
        self.voiceLatencyAverage = voiceLatencyAverage
        self.transcriberLatencyAverage = transcriberLatencyAverage
        self.endpointingLatencyAverage = endpointingLatencyAverage
        self.turnLatencyAverage = turnLatencyAverage
        self.fromTransportLatencyAverage = fromTransportLatencyAverage
        self.toTransportLatencyAverage = toTransportLatencyAverage
        self.numUserInterrupted = numUserInterrupted
        self.numAssistantInterrupted = numAssistantInterrupted
        self.turnLatencyUnmeasuredTracked = turnLatencyUnmeasuredTracked
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.gptLive = try container.decodeIfPresent(GptLiveLatencyMetrics.self, forKey: .gptLive)
        self.turnLatencies = try container.decodeIfPresent([TurnLatency].self, forKey: .turnLatencies)
        self.modelLatencyAverage = try container.decodeIfPresent(Double.self, forKey: .modelLatencyAverage)
        self.voiceLatencyAverage = try container.decodeIfPresent(Double.self, forKey: .voiceLatencyAverage)
        self.transcriberLatencyAverage = try container.decodeIfPresent(Double.self, forKey: .transcriberLatencyAverage)
        self.endpointingLatencyAverage = try container.decodeIfPresent(Double.self, forKey: .endpointingLatencyAverage)
        self.turnLatencyAverage = try container.decodeIfPresent(Double.self, forKey: .turnLatencyAverage)
        self.fromTransportLatencyAverage = try container.decodeIfPresent(Double.self, forKey: .fromTransportLatencyAverage)
        self.toTransportLatencyAverage = try container.decodeIfPresent(Double.self, forKey: .toTransportLatencyAverage)
        self.numUserInterrupted = try container.decodeIfPresent(Double.self, forKey: .numUserInterrupted)
        self.numAssistantInterrupted = try container.decodeIfPresent(Double.self, forKey: .numAssistantInterrupted)
        self.turnLatencyUnmeasuredTracked = try container.decodeIfPresent(Bool.self, forKey: .turnLatencyUnmeasuredTracked)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.gptLive, forKey: .gptLive)
        try container.encodeIfPresent(self.turnLatencies, forKey: .turnLatencies)
        try container.encodeIfPresent(self.modelLatencyAverage, forKey: .modelLatencyAverage)
        try container.encodeIfPresent(self.voiceLatencyAverage, forKey: .voiceLatencyAverage)
        try container.encodeIfPresent(self.transcriberLatencyAverage, forKey: .transcriberLatencyAverage)
        try container.encodeIfPresent(self.endpointingLatencyAverage, forKey: .endpointingLatencyAverage)
        try container.encodeIfPresent(self.turnLatencyAverage, forKey: .turnLatencyAverage)
        try container.encodeIfPresent(self.fromTransportLatencyAverage, forKey: .fromTransportLatencyAverage)
        try container.encodeIfPresent(self.toTransportLatencyAverage, forKey: .toTransportLatencyAverage)
        try container.encodeIfPresent(self.numUserInterrupted, forKey: .numUserInterrupted)
        try container.encodeIfPresent(self.numAssistantInterrupted, forKey: .numAssistantInterrupted)
        try container.encodeIfPresent(self.turnLatencyUnmeasuredTracked, forKey: .turnLatencyUnmeasuredTracked)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case gptLive
        case turnLatencies
        case modelLatencyAverage
        case voiceLatencyAverage
        case transcriberLatencyAverage
        case endpointingLatencyAverage
        case turnLatencyAverage
        case fromTransportLatencyAverage
        case toTransportLatencyAverage
        case numUserInterrupted
        case numAssistantInterrupted
        case turnLatencyUnmeasuredTracked
    }
}