import Foundation

public indirect enum GuardrailArgumentSchemaPatternPropertiesValue: Codable, Hashable, Sendable {
    case bool(Bool)
    case guardrailArgumentSchema(GuardrailArgumentSchema)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(Bool.self) {
            self = .bool(value)
        } else if let value = try? container.decode(GuardrailArgumentSchema.self) {
            self = .guardrailArgumentSchema(value)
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
        case .bool(let value):
            try container.encode(value)
        case .guardrailArgumentSchema(let value):
            try container.encode(value)
        }
    }
}