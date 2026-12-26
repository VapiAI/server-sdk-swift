import Foundation

public struct SkillConflictResponseDto: Codable, Hashable, Sendable {
    /// This is the kind of conflict:
    /// - `skill_name_conflict`: another skill in the organization has this name.
    /// - `skill_write_conflict`: another write to this skill is in progress. Retry with backoff.
    /// - `version_pinned`: saved versions pin a version of this skill, listed in `pinnedBy`.
    /// - `skill_in_use`: assistants (`assistantIds`), saved assistant versions (`followedBy`) or active sessions (`sessionIds`) use this skill.
    public let error: SkillConflictResponseDtoError
    /// These are the saved versions that pin a version of this skill. Present
    /// with `version_pinned`.
    public let pinnedBy: [VersionPinReference]?
    /// These are the assistants whose model uses this skill through `skillIds` or
    /// `skillRefs`. Present with `skill_in_use`.
    public let assistantIds: [String]?
    /// These are the saved assistant versions that use this skill. Present with
    /// `skill_in_use`.
    public let followedBy: [SkillFollowerReference]?
    /// These are the active sessions whose assistant uses this skill. Present
    /// with `skill_in_use`.
    public let sessionIds: [String]?
    /// This is the reason the write was refused.
    public let message: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        error: SkillConflictResponseDtoError,
        pinnedBy: [VersionPinReference]? = nil,
        assistantIds: [String]? = nil,
        followedBy: [SkillFollowerReference]? = nil,
        sessionIds: [String]? = nil,
        message: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.error = error
        self.pinnedBy = pinnedBy
        self.assistantIds = assistantIds
        self.followedBy = followedBy
        self.sessionIds = sessionIds
        self.message = message
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.error = try container.decode(SkillConflictResponseDtoError.self, forKey: .error)
        self.pinnedBy = try container.decodeIfPresent([VersionPinReference].self, forKey: .pinnedBy)
        self.assistantIds = try container.decodeIfPresent([String].self, forKey: .assistantIds)
        self.followedBy = try container.decodeIfPresent([SkillFollowerReference].self, forKey: .followedBy)
        self.sessionIds = try container.decodeIfPresent([String].self, forKey: .sessionIds)
        self.message = try container.decode(String.self, forKey: .message)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.error, forKey: .error)
        try container.encodeIfPresent(self.pinnedBy, forKey: .pinnedBy)
        try container.encodeIfPresent(self.assistantIds, forKey: .assistantIds)
        try container.encodeIfPresent(self.followedBy, forKey: .followedBy)
        try container.encodeIfPresent(self.sessionIds, forKey: .sessionIds)
        try container.encode(self.message, forKey: .message)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case error
        case pinnedBy
        case assistantIds
        case followedBy
        case sessionIds
        case message
    }
}