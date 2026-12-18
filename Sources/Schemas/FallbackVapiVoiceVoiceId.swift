import Foundation

/// The voice to use: a built-in Vapi voice name, or a cloned voice ID with version 2 or latest.
public enum FallbackVapiVoiceVoiceId: Codable, Hashable, Sendable {
    case fallbackVapiVoiceVoiceIdZero(FallbackVapiVoiceVoiceIdZero)
    case string(String)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(FallbackVapiVoiceVoiceIdZero.self) {
            self = .fallbackVapiVoiceVoiceIdZero(value)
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
        case .fallbackVapiVoiceVoiceIdZero(let value):
            try container.encode(value)
        case .string(let value):
            try container.encode(value)
        }
    }
}