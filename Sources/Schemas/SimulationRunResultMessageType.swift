import Foundation

public enum SimulationRunResultMessageType: String, Codable, Hashable, CaseIterable, Sendable {
    case simulationRunResult = "simulation.run.result"
}