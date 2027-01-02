import Foundation

/// This is the name of the model. Ex. cognitivecomputations/dolphin-mixtral-8x7b
public enum PhonicModelModel: String, Codable, Hashable, CaseIterable, Sendable {
    case phonic11 = "phonic-1.1"
    case phonic1 = "phonic-1"
}