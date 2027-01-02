import Foundation

/// Workspace access level for the dictionary
public enum CreateElevenLabsPronunciationDictionaryFromFileDtoWorkspaceAccess: String, Codable, Hashable, CaseIterable, Sendable {
    case admin
    case editor
    case viewer
}