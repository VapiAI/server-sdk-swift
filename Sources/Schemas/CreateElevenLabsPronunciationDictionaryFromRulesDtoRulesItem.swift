import Foundation

public enum CreateElevenLabsPronunciationDictionaryFromRulesDtoRulesItem: Codable, Hashable, Sendable {
    case alias(ElevenLabsAliasRule)
    case phoneme(ElevenLabsPhonemeRule)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .type)
        switch discriminant {
        case "alias":
            self = .alias(try ElevenLabsAliasRule(from: decoder))
        case "phoneme":
            self = .phoneme(try ElevenLabsPhonemeRule(from: decoder))
        default:
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown shape discriminant value: \(discriminant)"
                )
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case .alias(let data):
            try container.encode("alias", forKey: .type)
            try data.encode(to: encoder)
        case .phoneme(let data):
            try container.encode("phoneme", forKey: .type)
            try data.encode(to: encoder)
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
    }
}