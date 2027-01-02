import Foundation

public enum GuardrailArgumentSchemaTypeOneItem: String, Codable, Hashable, CaseIterable, Sendable {
    case string
    case number
    case integer
    case boolean
    case array
    case object
    case null
}