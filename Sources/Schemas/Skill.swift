import Foundation

public struct Skill: Codable, Hashable, Sendable {
    /// This is the label of the newest published version, e.g. "v3". Null until
    /// the first version is published.
    public let latestVersion: Nullable<String>?
    /// This is the name of the skill. The assistant sees it in the `load_skill`
    /// tool, so it must be lowercase letters, digits and single hyphens
    /// (kebab-case), at most 64 characters.
    public let name: String
    /// This is the description of the skill. The assistant reads it to decide
    /// when to load the skill, so say what it covers and when to use it.
    public let description: String
    /// Markdown instructions loaded into the conversation when the assistant
    /// calls the `load_skill` tool. Supports call variables such as
    /// `{{customer.number}}`, filled in when the skill loads.
    public let content: String
    /// These are the function names of the assistant tools this skill owns.
    /// Until the assistant loads this skill in a conversation, a call to one of
    /// them is refused with a note to load the skill first, so the procedure's
    /// steps are in front of the model before it acts. A tool that several
    /// skills list is allowed once any of them is loaded. Leave it empty for a
    /// skill that only gives instructions. `load_skill` is reserved for the tool
    /// that loads skills and is refused.
    public let toolNames: Nullable<[String]>?
    /// This is optional metadata stored with the skill, such as the remaining
    /// frontmatter fields of an imported SKILL.md. Vapi stores it as given and
    /// does not read it.
    public let metadata: Nullable<[String: JSONValue]>?
    /// This is the unique identifier for the skill.
    public let id: String
    /// This is the unique identifier for the org that this skill belongs to.
    public let orgId: String
    /// This is the ISO 8601 date-time string of when the skill was created.
    public let createdAt: Date
    /// This is the ISO 8601 date-time string of when the skill was last updated.
    public let updatedAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        latestVersion: Nullable<String>? = nil,
        name: String,
        description: String,
        content: String,
        toolNames: Nullable<[String]>? = nil,
        metadata: Nullable<[String: JSONValue]>? = nil,
        id: String,
        orgId: String,
        createdAt: Date,
        updatedAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.latestVersion = latestVersion
        self.name = name
        self.description = description
        self.content = content
        self.toolNames = toolNames
        self.metadata = metadata
        self.id = id
        self.orgId = orgId
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.latestVersion = try container.decodeNullableIfPresent(String.self, forKey: .latestVersion)
        self.name = try container.decode(String.self, forKey: .name)
        self.description = try container.decode(String.self, forKey: .description)
        self.content = try container.decode(String.self, forKey: .content)
        self.toolNames = try container.decodeNullableIfPresent([String].self, forKey: .toolNames)
        self.metadata = try container.decodeNullableIfPresent([String: JSONValue].self, forKey: .metadata)
        self.id = try container.decode(String.self, forKey: .id)
        self.orgId = try container.decode(String.self, forKey: .orgId)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.latestVersion, forKey: .latestVersion)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.content, forKey: .content)
        try container.encodeNullableIfPresent(self.toolNames, forKey: .toolNames)
        try container.encodeNullableIfPresent(self.metadata, forKey: .metadata)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.orgId, forKey: .orgId)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case latestVersion
        case name
        case description
        case content
        case toolNames
        case metadata
        case id
        case orgId
        case createdAt
        case updatedAt
    }
}