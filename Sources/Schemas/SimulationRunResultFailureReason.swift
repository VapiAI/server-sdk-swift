import Foundation

public enum SimulationRunResultFailureReason: String, Codable, Hashable, CaseIterable, Sendable {
    case evaluation
    case timeout
    case infrastructure
    case execution
}