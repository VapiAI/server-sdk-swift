import Foundation

public struct BotSpeechPause: Codable, Hashable, Sendable {
    /// Longest observed gap between consecutive fragments in milliseconds.
    public let longestMs: Double
    /// End timestamp when this measurement was made.
    public let endTime: Double
    /// Estimated playback end in milliseconds when queued audio outlasts the alignment timestamps.
    public let playbackEndTime: Double?
    /// Aligned silence before the first spoken word, in milliseconds.
    public let leadingSilenceMs: Double?
    /// Aligned silence queued after the last spoken word, in milliseconds.
    public let queuedSilenceMs: Double?
    /// Combined duration at the time of the measurement, in the containing message's units.
    public let duration: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        longestMs: Double,
        endTime: Double,
        playbackEndTime: Double? = nil,
        leadingSilenceMs: Double? = nil,
        queuedSilenceMs: Double? = nil,
        duration: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.longestMs = longestMs
        self.endTime = endTime
        self.playbackEndTime = playbackEndTime
        self.leadingSilenceMs = leadingSilenceMs
        self.queuedSilenceMs = queuedSilenceMs
        self.duration = duration
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.longestMs = try container.decode(Double.self, forKey: .longestMs)
        self.endTime = try container.decode(Double.self, forKey: .endTime)
        self.playbackEndTime = try container.decodeIfPresent(Double.self, forKey: .playbackEndTime)
        self.leadingSilenceMs = try container.decodeIfPresent(Double.self, forKey: .leadingSilenceMs)
        self.queuedSilenceMs = try container.decodeIfPresent(Double.self, forKey: .queuedSilenceMs)
        self.duration = try container.decodeIfPresent(Double.self, forKey: .duration)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.longestMs, forKey: .longestMs)
        try container.encode(self.endTime, forKey: .endTime)
        try container.encodeIfPresent(self.playbackEndTime, forKey: .playbackEndTime)
        try container.encodeIfPresent(self.leadingSilenceMs, forKey: .leadingSilenceMs)
        try container.encodeIfPresent(self.queuedSilenceMs, forKey: .queuedSilenceMs)
        try container.encodeIfPresent(self.duration, forKey: .duration)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case longestMs
        case endTime
        case playbackEndTime
        case leadingSilenceMs
        case queuedSilenceMs
        case duration
    }
}