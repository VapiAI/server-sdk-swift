import Foundation

public struct StripeCreditTaxPreviewResponse: Codable, Hashable, Sendable {
    /// Whether the tax below is real; any other status means the card is charged the subtotal.
    public let status: StripeCreditTaxPreviewResponseStatus
    /// Credits bought, in cents.
    public let subtotalCents: Double
    /// Sales tax added on top, in cents; 0 unless `status` is `complete`.
    public let taxCents: Double
    /// What the card is charged, in cents.
    public let totalCents: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        status: StripeCreditTaxPreviewResponseStatus,
        subtotalCents: Double,
        taxCents: Double,
        totalCents: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.status = status
        self.subtotalCents = subtotalCents
        self.taxCents = taxCents
        self.totalCents = totalCents
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.status = try container.decode(StripeCreditTaxPreviewResponseStatus.self, forKey: .status)
        self.subtotalCents = try container.decode(Double.self, forKey: .subtotalCents)
        self.taxCents = try container.decode(Double.self, forKey: .taxCents)
        self.totalCents = try container.decode(Double.self, forKey: .totalCents)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.subtotalCents, forKey: .subtotalCents)
        try container.encode(self.taxCents, forKey: .taxCents)
        try container.encode(self.totalCents, forKey: .totalCents)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case status
        case subtotalCents
        case taxCents
        case totalCents
    }
}