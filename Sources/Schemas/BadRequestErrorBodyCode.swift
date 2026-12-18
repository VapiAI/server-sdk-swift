import Foundation

public enum BadRequestErrorBodyCode: String, Codable, Hashable, CaseIterable, Sendable {
    case phoneNumberAreaCodeUnavailable = "PHONE_NUMBER_AREA_CODE_UNAVAILABLE"
    case phoneNumberInventoryUnavailable = "PHONE_NUMBER_INVENTORY_UNAVAILABLE"
}