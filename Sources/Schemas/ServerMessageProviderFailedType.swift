import Foundation

/// Opt in through assistant.serverMessages to receive provider failures during calls.
public enum ServerMessageProviderFailedType: String, Codable, Hashable, CaseIterable, Sendable {
    case providerFailed = "provider.failed"
}