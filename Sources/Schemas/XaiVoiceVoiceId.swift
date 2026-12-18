import Foundation

/// Built-in voices: eve, ara, rex, sal, leo. Cloned voice IDs are also accepted.
public enum XaiVoiceVoiceId: Codable, Hashable, Sendable {
    case string(String)
    case xaiVoiceVoiceIdZero(XaiVoiceVoiceIdZero)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(String.self) {
            self = .string(value)
        } else if let value = try? container.decode(XaiVoiceVoiceIdZero.self) {
            self = .xaiVoiceVoiceIdZero(value)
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
        case .string(let value):
            try container.encode(value)
        case .xaiVoiceVoiceIdZero(let value):
            try container.encode(value)
        }
    }
}