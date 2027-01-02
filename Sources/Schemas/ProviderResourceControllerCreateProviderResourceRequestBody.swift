import Foundation

public enum ProviderResourceControllerCreateProviderResourceRequestBody: Codable, Hashable, Sendable {
    case createCartesiaPronunciationDictionaryDto(CreateCartesiaPronunciationDictionaryDto)
    case createElevenLabsPronunciationDictionaryFromRulesDto(CreateElevenLabsPronunciationDictionaryFromRulesDto)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(CreateCartesiaPronunciationDictionaryDto.self) {
            self = .createCartesiaPronunciationDictionaryDto(value)
        } else if let value = try? container.decode(CreateElevenLabsPronunciationDictionaryFromRulesDto.self) {
            self = .createElevenLabsPronunciationDictionaryFromRulesDto(value)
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
        case .createCartesiaPronunciationDictionaryDto(let value):
            try container.encode(value)
        case .createElevenLabsPronunciationDictionaryFromRulesDto(let value):
            try container.encode(value)
        }
    }
}