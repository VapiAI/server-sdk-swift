import Foundation

/// Whether the tax below is real; any other status means the card is charged the subtotal.
public enum StripeCreditTaxPreviewResponseStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case disabled
    case noLocation = "no_location"
    case unavailable
    case complete
}