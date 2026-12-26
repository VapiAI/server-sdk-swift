import Foundation

public enum PostGoodbyeDecisionSource: String, Codable, Hashable, CaseIterable, Sendable {
    case transcript
    case silenceTimer
}