import Foundation

/// Built-in voices: eve, ara, rex, sal, leo. Cloned voice IDs are also accepted.
public enum FallbackXaiVoiceVoiceId: Codable, Hashable, Sendable {
    case fallbackXaiVoiceVoiceIdZero(FallbackXaiVoiceVoiceIdZero)
    case string(String)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(FallbackXaiVoiceVoiceIdZero.self) {
            self = .fallbackXaiVoiceVoiceIdZero(value)
        } else if let value = try? container.decode(String.self) {
            self = .string(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .fallbackXaiVoiceVoiceIdZero(let value):
            try container.encode(value)
        case .string(let value):
            try container.encode(value)
        }
    }
}