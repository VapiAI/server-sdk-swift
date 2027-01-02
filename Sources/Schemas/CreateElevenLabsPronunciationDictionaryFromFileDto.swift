import Foundation

public struct CreateElevenLabsPronunciationDictionaryFromFileDto: Codable, Hashable, Sendable {
    /// The name of the pronunciation dictionary, used for identification only
    public let name: String
    /// A description of the pronunciation dictionary, used for identification only
    public let description: String?
    /// Workspace access level for the dictionary
    public let workspaceAccess: CreateElevenLabsPronunciationDictionaryFromFileDtoWorkspaceAccess?
    /// Lexicon .pls file
    public let file: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String,
        description: String? = nil,
        workspaceAccess: CreateElevenLabsPronunciationDictionaryFromFileDtoWorkspaceAccess? = nil,
        file: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.description = description
        self.workspaceAccess = workspaceAccess
        self.file = file
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(String.self, forKey: .name)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.workspaceAccess = try container.decodeIfPresent(CreateElevenLabsPronunciationDictionaryFromFileDtoWorkspaceAccess.self, forKey: .workspaceAccess)
        self.file = try container.decode(String.self, forKey: .file)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.name, forKey: .name)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.workspaceAccess, forKey: .workspaceAccess)
        try container.encode(self.file, forKey: .file)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case description
        case workspaceAccess
        case file
    }
}