import Foundation

/// Whether the customer configured the replacement or Vapi selected it.
public enum ProviderFailedFallbackSource: String, Codable, Hashable, CaseIterable, Sendable {
    case customer
    case vapi
}