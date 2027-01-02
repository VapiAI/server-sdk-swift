import Foundation

public struct CreateCartesiaPronunciationDictionaryDto: Codable, Hashable, Sendable {
    /// Name for the new pronunciation dictionary
    public let name: String
    /// Optional initial list of pronunciation mappings
    public let items: [CartesiaPronunciationDictItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String,
        items: [CartesiaPronunciationDictItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.items = items
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(String.self, forKey: .name)
        self.items = try container.decodeIfPresent([CartesiaPronunciationDictItem].self, forKey: .items)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.name, forKey: .name)
        try container.encodeIfPresent(self.items, forKey: .items)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case items
    }
}