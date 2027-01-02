import Foundation

public enum GptLiveHandoffLatencyOutcome: String, Codable, Hashable, CaseIterable, Sendable {
    case completed
    case error
    case cancelled
    case unknown
    case incomplete
}