import Foundation

public enum ProviderResourceControllerUpdateProviderResourceRequestBody: Codable, Hashable, Sendable {
    case updateCartesiaPronunciationDictionaryDto(UpdateCartesiaPronunciationDictionaryDto)
    case updateElevenLabsPronunciationDictionaryDto(UpdateElevenLabsPronunciationDictionaryDto)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(UpdateCartesiaPronunciationDictionaryDto.self) {
            self = .updateCartesiaPronunciationDictionaryDto(value)
        } else if let value = try? container.decode(UpdateElevenLabsPronunciationDictionaryDto.self) {
            self = .updateElevenLabsPronunciationDictionaryDto(value)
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
        case .updateCartesiaPronunciationDictionaryDto(let value):
            try container.encode(value)
        case .updateElevenLabsPronunciationDictionaryDto(let value):
            try container.encode(value)
        }
    }
}