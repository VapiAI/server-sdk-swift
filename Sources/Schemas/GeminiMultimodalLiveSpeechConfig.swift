import Foundation

/// Speech-output configuration for Gemini Multimodal Live.
public struct GeminiMultimodalLiveSpeechConfig: Codable, Hashable, Sendable {
    public let languageCode: String?
    /// Voice configuration used for Gemini Multimodal Live speech output.
    public let voiceConfig: GeminiMultimodalLiveVoiceConfig?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        languageCode: String? = nil,
        voiceConfig: GeminiMultimodalLiveVoiceConfig? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.languageCode = languageCode
        self.voiceConfig = voiceConfig
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.languageCode = try container.decodeIfPresent(String.self, forKey: .languageCode)
        self.voiceConfig = try container.decodeIfPresent(GeminiMultimodalLiveVoiceConfig.self, forKey: .voiceConfig)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.languageCode, forKey: .languageCode)
        try container.encodeIfPresent(self.voiceConfig, forKey: .voiceConfig)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case languageCode
        case voiceConfig
    }
}