import Foundation

public struct StripeCreditTaxPreviewDto: Codable, Hashable, Sendable {
    /// Dollars of credits to buy; the invoice subtotal.
    public let amount: Double
    /// Two-letter country typed for a new card. Omitted: the saved card's or the customer's location is used.
    public let country: String?
    /// ZIP or postal code typed for a new card.
    public let postalCode: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        amount: Double,
        country: String? = nil,
        postalCode: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.amount = amount
        self.country = country
        self.postalCode = postalCode
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.amount = try container.decode(Double.self, forKey: .amount)
        self.country = try container.decodeIfPresent(String.self, forKey: .country)
        self.postalCode = try container.decodeIfPresent(String.self, forKey: .postalCode)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.amount, forKey: .amount)
        try container.encodeIfPresent(self.country, forKey: .country)
        try container.encodeIfPresent(self.postalCode, forKey: .postalCode)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case amount
        case country
        case postalCode
    }
}