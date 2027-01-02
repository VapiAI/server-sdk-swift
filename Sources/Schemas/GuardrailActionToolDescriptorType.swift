import Foundation

/// Tool variants supported by guardrail execution.
public enum GuardrailActionToolDescriptorType: String, Codable, Hashable, CaseIterable, Sendable {
    case endCall
    case transferCall
    case function
    case apiRequest
    case sms
}