import Foundation

/// This is the type of backoff plan to use. Defaults to fixed.
/// 
/// @default fixed
public enum BackoffPlanType: String, Codable, Hashable, CaseIterable, Sendable {
    case fixed
    case exponential
}