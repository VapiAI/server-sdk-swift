import Foundation

public enum PostGoodbyeDecisionAnswer: String, Codable, Hashable, CaseIterable, Sendable {
    case goodbye
    case question
    case holdOn = "hold_on"
    case voicemailPrompt = "voicemail_prompt"
    case other
}