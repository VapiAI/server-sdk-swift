import Foundation

public struct BadRequestErrorBody: Codable, Hashable, Sendable {
    public let statusCode: Int
    public let message: BadRequestErrorBodyMessage
    public let error: String?
    public let code: BadRequestErrorBodyCode?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        statusCode: Int,
        message: BadRequestErrorBodyMessage,
        error: String? = nil,
        code: BadRequestErrorBodyCode? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.statusCode = statusCode
        self.message = message
        self.error = error
        self.code = code
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.statusCode = try container.decode(Int.self, forKey: .statusCode)
        self.message = try container.decode(BadRequestErrorBodyMessage.self, forKey: .message)
        self.error = try container.decodeIfPresent(String.self, forKey: .error)
        self.code = try container.decodeIfPresent(BadRequestErrorBodyCode.self, forKey: .code)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.statusCode, forKey: .statusCode)
        try container.encode(self.message, forKey: .message)
        try container.encodeIfPresent(self.error, forKey: .error)
        try container.encodeIfPresent(self.code, forKey: .code)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case statusCode
        case message
        case error
        case code
    }
}