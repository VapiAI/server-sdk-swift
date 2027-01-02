import Foundation

/// Individual cancellations take precedence over failures, matching the parent run. Inspect itemCounts.failed even when canceled.
public enum SimulationRunResultMessageStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case passed
    case failed
    case canceled
}