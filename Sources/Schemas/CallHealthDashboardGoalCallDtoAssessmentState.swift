import Foundation

/// Classification progress after goal evaluation. Absent while waiting for a goal outcome.
public enum CallHealthDashboardGoalCallDtoAssessmentState: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case unavailable
    case skipped
    case error
    case excluded
    case complete
    case partial
}