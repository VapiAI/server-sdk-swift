import Foundation

public enum GuardrailArgumentSchemaType: Codable, Hashable, Sendable {
    case guardrailArgumentSchemaTypeOneItemArray([GuardrailArgumentSchemaTypeOneItem])
    case guardrailArgumentSchemaTypeZero(GuardrailArgumentSchemaTypeZero)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode([GuardrailArgumentSchemaTypeOneItem].self) {
            self = .guardrailArgumentSchemaTypeOneItemArray(value)
        } else if let value = try? container.decode(GuardrailArgumentSchemaTypeZero.self) {
            self = .guardrailArgumentSchemaTypeZero(value)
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
        case .guardrailArgumentSchemaTypeOneItemArray(let value):
            try container.encode(value)
        case .guardrailArgumentSchemaTypeZero(let value):
            try container.encode(value)
        }
    }
}