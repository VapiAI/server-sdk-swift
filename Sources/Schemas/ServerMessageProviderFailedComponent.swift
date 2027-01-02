import Foundation

/// The component that encountered the provider failure.
public enum ServerMessageProviderFailedComponent: String, Codable, Hashable, CaseIterable, Sendable {
    case voice
    case transcriber
    case model
}