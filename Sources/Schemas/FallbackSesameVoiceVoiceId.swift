import Foundation

/// Use a built-in Sesame voice name or a custom voice UUID.
public enum FallbackSesameVoiceVoiceId: Codable, Hashable, Sendable {
    case fallbackSesameVoiceVoiceIdZero(FallbackSesameVoiceVoiceIdZero)
    case string(String)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(FallbackSesameVoiceVoiceIdZero.self) {
            self = .fallbackSesameVoiceVoiceIdZero(value)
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
        case .fallbackSesameVoiceVoiceIdZero(let value):
            try container.encode(value)
        case .string(let value):
            try container.encode(value)
        }
    }
}