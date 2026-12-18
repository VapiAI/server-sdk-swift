import Foundation

/// This is the kind of conflict:
/// - `skill_name_conflict`: another skill in the organization has this name.
/// - `skill_write_conflict`: another write to this skill is in progress. Retry with backoff.
/// - `version_pinned`: saved versions pin a version of this skill, listed in `pinnedBy`.
/// - `skill_in_use`: assistants (`assistantIds`), saved assistant versions (`followedBy`) or active sessions (`sessionIds`) use this skill.
public enum SkillConflictResponseDtoError: String, Codable, Hashable, CaseIterable, Sendable {
    case skillNameConflict = "skill_name_conflict"
    case skillWriteConflict = "skill_write_conflict"
    case versionPinned = "version_pinned"
    case skillInUse = "skill_in_use"
}