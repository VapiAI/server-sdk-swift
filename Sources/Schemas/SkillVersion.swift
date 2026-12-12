import Foundation

public struct SkillVersion: Codable, Hashable, Sendable {
    /// Optional human-readable label for this version. Pass `null` to clear.
    public let versionName: Nullable<String>?
    /// Optional description for this version. Pass `null` to clear.
    public let versionDescription: Nullable<String>?
    /// This is the skill name at the time of this version.
    public let name: Nullable<String>?
    /// This is the skill description at the time of this version.
    public let description: Nullable<String>?
    /// Markdown instructions loaded into the conversation when the assistant
    /// calls the `load_skill` tool. Supports call variables such as
    /// `{{customer.number}}`, filled in when the skill loads.
    public let content: Nullable<String>?
    /// This is the skill metadata at the time of this version.
    public let metadata: Nullable<[String: JSONValue]>?
    /// These are the function names of the tools the skill owned at the time of
    /// this version.
    public let toolNames: Nullable<[String]>?
    /// This is the unique identifier for the version row.
    public let id: String
    /// This is the unique identifier for the org that owns this version.
    public let orgId: String
    /// This is the unique identifier for the skill this version was snapshotted from.
    public let skillId: String
    /// This is the public monotonic version label, e.g. "v1".
    /// System-owned and incremented per skill; never user-supplied.
    public let version: String
    /// This is the SHA-256 hex of the snapshotted content used for no-op detection.
    public let configHash: String
    /// This is the prior version label (vN-1). Null on v1 or for branch roots.
    public let parentVersion: Nullable<String>?
    /// This is the actor that wrote this version. Email when created via JWT, null when created via API.
    public let createdBy: Nullable<String>?
    /// This is the soft-delete timestamp. Null when active.
    public let deletedAt: Nullable<Date>?
    /// This is the ISO 8601 date-time string of when the version was created.
    public let createdAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        versionName: Nullable<String>? = nil,
        versionDescription: Nullable<String>? = nil,
        name: Nullable<String>? = nil,
        description: Nullable<String>? = nil,
        content: Nullable<String>? = nil,
        metadata: Nullable<[String: JSONValue]>? = nil,
        toolNames: Nullable<[String]>? = nil,
        id: String,
        orgId: String,
        skillId: String,
        version: String,
        configHash: String,
        parentVersion: Nullable<String>? = nil,
        createdBy: Nullable<String>? = nil,
        deletedAt: Nullable<Date>? = nil,
        createdAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.versionName = versionName
        self.versionDescription = versionDescription
        self.name = name
        self.description = description
        self.content = content
        self.metadata = metadata
        self.toolNames = toolNames
        self.id = id
        self.orgId = orgId
        self.skillId = skillId
        self.version = version
        self.configHash = configHash
        self.parentVersion = parentVersion
        self.createdBy = createdBy
        self.deletedAt = deletedAt
        self.createdAt = createdAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.versionName = try container.decodeNullableIfPresent(String.self, forKey: .versionName)
        self.versionDescription = try container.decodeNullableIfPresent(String.self, forKey: .versionDescription)
        self.name = try container.decodeNullableIfPresent(String.self, forKey: .name)
        self.description = try container.decodeNullableIfPresent(String.self, forKey: .description)
        self.content = try container.decodeNullableIfPresent(String.self, forKey: .content)
        self.metadata = try container.decodeNullableIfPresent([String: JSONValue].self, forKey: .metadata)
        self.toolNames = try container.decodeNullableIfPresent([String].self, forKey: .toolNames)
        self.id = try container.decode(String.self, forKey: .id)
        self.orgId = try container.decode(String.self, forKey: .orgId)
        self.skillId = try container.decode(String.self, forKey: .skillId)
        self.version = try container.decode(String.self, forKey: .version)
        self.configHash = try container.decode(String.self, forKey: .configHash)
        self.parentVersion = try container.decodeNullableIfPresent(String.self, forKey: .parentVersion)
        self.createdBy = try container.decodeNullableIfPresent(String.self, forKey: .createdBy)
        self.deletedAt = try container.decodeNullableIfPresent(Date.self, forKey: .deletedAt)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.versionName, forKey: .versionName)
        try container.encodeNullableIfPresent(self.versionDescription, forKey: .versionDescription)
        try container.encodeNullableIfPresent(self.name, forKey: .name)
        try container.encodeNullableIfPresent(self.description, forKey: .description)
        try container.encodeNullableIfPresent(self.content, forKey: .content)
        try container.encodeNullableIfPresent(self.metadata, forKey: .metadata)
        try container.encodeNullableIfPresent(self.toolNames, forKey: .toolNames)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.orgId, forKey: .orgId)
        try container.encode(self.skillId, forKey: .skillId)
        try container.encode(self.version, forKey: .version)
        try container.encode(self.configHash, forKey: .configHash)
        try container.encodeNullableIfPresent(self.parentVersion, forKey: .parentVersion)
        try container.encodeNullableIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeNullableIfPresent(self.deletedAt, forKey: .deletedAt)
        try container.encode(self.createdAt, forKey: .createdAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case versionName
        case versionDescription
        case name
        case description
        case content
        case metadata
        case toolNames
        case id
        case orgId
        case skillId
        case version
        case configHash
        case parentVersion
        case createdBy
        case deletedAt
        case createdAt
    }
}