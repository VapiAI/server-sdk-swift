import Foundation

/// Accepted result of the selected goal, independent of issue membership.
public enum CallHealthDashboardCallResponseDtoGoalOutcome: String, Codable, Hashable, CaseIterable, Sendable {
    case goalMet = "goal_met"
    case goalNotMet = "goal_not_met"
    case notApplicable = "not_applicable"
}