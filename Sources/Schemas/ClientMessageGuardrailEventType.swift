import Foundation

/// This is the type of the message. "guardrail-event" is sent when an assistant's guardrails activate and each time a checked reply reaches its outcome or its recovery action's outcome changes. Client-only and opt-in.
public enum ClientMessageGuardrailEventType: String, Codable, Hashable, CaseIterable, Sendable {
    case guardrailEvent = "guardrail-event"
}