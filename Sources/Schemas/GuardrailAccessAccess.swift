import Foundation

/// Only `enabled` may configure guardrails. `compliance-restricted` means the organization's compliance settings, or a HIPAA route this deployment cannot run, keep guardrails off; `disabled` means guardrails are not rolled out to it.
public enum GuardrailAccessAccess: String, Codable, Hashable, CaseIterable, Sendable {
    case enabled
    case complianceRestricted = "compliance-restricted"
    case disabled
}