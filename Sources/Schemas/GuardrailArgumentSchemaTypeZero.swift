import Foundation

public enum GuardrailArgumentSchemaTypeZero: String, Codable, Hashable, CaseIterable, Sendable {
    case string
    case number
    case integer
    case boolean
    case array
    case object
    case null
}