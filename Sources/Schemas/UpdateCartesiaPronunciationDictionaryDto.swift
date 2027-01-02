import Foundation

public struct UpdateCartesiaPronunciationDictionaryDto: Codable, Hashable, Sendable {
    /// New name for the pronunciation dictionary
    public let name: String?
    /// Items to add to the dictionary
    public let itemsToAdd: [CartesiaPronunciationDictItem]?
    /// List of text values to remove from the dictionary
    public let itemsToRemove: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String? = nil,
        itemsToAdd: [CartesiaPronunciationDictItem]? = nil,
        itemsToRemove: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.itemsToAdd = itemsToAdd
        self.itemsToRemove = itemsToRemove
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.itemsToAdd = try container.decodeIfPresent([CartesiaPronunciationDictItem].self, forKey: .itemsToAdd)
        self.itemsToRemove = try container.decodeIfPresent([String].self, forKey: .itemsToRemove)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.itemsToAdd, forKey: .itemsToAdd)
        try container.encodeIfPresent(self.itemsToRemove, forKey: .itemsToRemove)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case itemsToAdd
        case itemsToRemove
    }
}