import Foundation

/// This is the kind of row that follows the skill. Always `assistant_version`.
public enum SkillFollowerReferenceSourceType: String, Codable, Hashable, CaseIterable, Sendable {
    case assistantVersion = "assistant_version"
}