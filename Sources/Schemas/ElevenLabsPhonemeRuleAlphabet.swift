import Foundation

/// The phonetic alphabet used
public enum ElevenLabsPhonemeRuleAlphabet: String, Codable, Hashable, CaseIterable, Sendable {
    case ipa
    case cmuArpabet = "cmu-arpabet"
}