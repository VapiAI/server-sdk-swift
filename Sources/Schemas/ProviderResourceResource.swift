import Foundation

/// This is the full resource data from the provider's API.
public enum ProviderResourceResource: Codable, Hashable, Sendable {
    case cartesiaPronunciationDictionary(CartesiaPronunciationDictionary)
    case elevenLabsPronunciationDictionary(ElevenLabsPronunciationDictionary)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(CartesiaPronunciationDictionary.self) {
            self = .cartesiaPronunciationDictionary(value)
        } else if let value = try? container.decode(ElevenLabsPronunciationDictionary.self) {
            self = .elevenLabsPronunciationDictionary(value)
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
        case .cartesiaPronunciationDictionary(let value):
            try container.encode(value)
        case .elevenLabsPronunciationDictionary(let value):
            try container.encode(value)
        }
    }
}