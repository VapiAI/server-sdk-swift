import Foundation

/// The Datadog site where traces will be sent.
public enum CreateDatadogCredentialDtoSite: String, Codable, Hashable, CaseIterable, Sendable {
    case us1 = "US1"
    case us3 = "US3"
    case us5 = "US5"
    case eu1 = "EU1"
    case us1Fed = "US1-FED"
    case us2Fed = "US2-FED"
    case ap1 = "AP1"
    case ap2 = "AP2"
    case uk1 = "UK1"
}