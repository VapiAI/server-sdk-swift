import Foundation

public struct ClientMessageTranscript: Codable, Hashable, Sendable {
    /// This is the phone number that the message is associated with.
    public let phoneNumber: ClientMessageTranscriptPhoneNumber?
    /// This is the version label (e.g. `v3`) of the assistant the call was
    /// configured with. `null` for inline assistants, squad/workflow calls,
    /// pre-resolution assistant-request messages, and orgs not on
    /// assistant versioning.
    public let assistantVersion: Nullable<String>?
    /// This is the type of the message. "transcript" is sent as transcriber outputs partial or final transcript.
    public let type: ClientMessageTranscriptType
    /// Distinct language codes reported by the transcriber for a final caller
    /// transcript, in first-reported order. Absent if the transcriber did not
    /// report a language. Does not include configured defaults.
    public let detectedLanguages: [String]?
    /// This is the timestamp of the message.
    public let timestamp: Double?
    /// This is the call that the message is associated with.
    public let call: Call?
    /// This is the customer that the message is associated with.
    public let customer: CreateCustomerDto?
    /// This is the assistant that the message is associated with.
    public let assistant: CreateAssistantDto?
    /// This is the role for which the transcript is for.
    public let role: ClientMessageTranscriptRole
    /// This is the type of the transcript.
    public let transcriptType: ClientMessageTranscriptTranscriptType
    /// This is the transcript content.
    public let transcript: String
    /// The assistant was interrupted. Some of this text may not have been played.
    public let interrupted: Bool?
    /// The ID of the assistant that produced this transcript. Present on
    /// assistant-role events when an active assistant ID is available.
    public let assistantId: String?
    /// The name of the assistant that produced this transcript. Present on
    /// assistant-role events when an active assistant name is available.
    public let assistantName: String?
    /// Indicates if the transcript was filtered for security reasons.
    public let isFiltered: Bool?
    /// List of detected security threats if the transcript was filtered.
    public let detectedThreats: [String]?
    /// The original transcript before filtering (only included if content was filtered).
    public let originalTranscript: String?
    /// The transcriber's confidence score for this transcript, in [0, 1]. Only
    /// ever set alongside `confidenceSource` — see there for why an unmarked
    /// score is never included. Set only on final user-role transcripts: each
    /// live message carries the score of the one fragment it was built from, and
    /// `artifact.messages` agrees with it per fragment. A stored message built
    /// from several consecutive fragments reports the minimum across them as
    /// 'derived', so it can differ from the individual live messages that fed
    /// it. Partials never carry a score, because nothing stored exists for a
    /// partial's score to agree with.
    public let confidence: Double?
    /// Whether `confidence` came directly from the transcriber ('provider') or
    /// was computed by Vapi ('derived').
    /// 
    /// 'derived' means Vapi computed the score from the transcriber's per-word
    /// scores; the exact aggregation is provider-specific (an average, a median
    /// or a minimum, depending on the transcriber).
    /// 
    /// Absent means no trustworthy score was available for this transcript:
    /// either the transcriber does not report one, or the value it reported was
    /// invalid and was dropped.
    public let confidenceSource: ClientMessageTranscriptConfidenceSource?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        phoneNumber: ClientMessageTranscriptPhoneNumber? = nil,
        assistantVersion: Nullable<String>? = nil,
        type: ClientMessageTranscriptType,
        detectedLanguages: [String]? = nil,
        timestamp: Double? = nil,
        call: Call? = nil,
        customer: CreateCustomerDto? = nil,
        assistant: CreateAssistantDto? = nil,
        role: ClientMessageTranscriptRole,
        transcriptType: ClientMessageTranscriptTranscriptType,
        transcript: String,
        interrupted: Bool? = nil,
        assistantId: String? = nil,
        assistantName: String? = nil,
        isFiltered: Bool? = nil,
        detectedThreats: [String]? = nil,
        originalTranscript: String? = nil,
        confidence: Double? = nil,
        confidenceSource: ClientMessageTranscriptConfidenceSource? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.phoneNumber = phoneNumber
        self.assistantVersion = assistantVersion
        self.type = type
        self.detectedLanguages = detectedLanguages
        self.timestamp = timestamp
        self.call = call
        self.customer = customer
        self.assistant = assistant
        self.role = role
        self.transcriptType = transcriptType
        self.transcript = transcript
        self.interrupted = interrupted
        self.assistantId = assistantId
        self.assistantName = assistantName
        self.isFiltered = isFiltered
        self.detectedThreats = detectedThreats
        self.originalTranscript = originalTranscript
        self.confidence = confidence
        self.confidenceSource = confidenceSource
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.phoneNumber = try container.decodeIfPresent(ClientMessageTranscriptPhoneNumber.self, forKey: .phoneNumber)
        self.assistantVersion = try container.decodeNullableIfPresent(String.self, forKey: .assistantVersion)
        self.type = try container.decode(ClientMessageTranscriptType.self, forKey: .type)
        self.detectedLanguages = try container.decodeIfPresent([String].self, forKey: .detectedLanguages)
        self.timestamp = try container.decodeIfPresent(Double.self, forKey: .timestamp)
        self.call = try container.decodeIfPresent(Call.self, forKey: .call)
        self.customer = try container.decodeIfPresent(CreateCustomerDto.self, forKey: .customer)
        self.assistant = try container.decodeIfPresent(CreateAssistantDto.self, forKey: .assistant)
        self.role = try container.decode(ClientMessageTranscriptRole.self, forKey: .role)
        self.transcriptType = try container.decode(ClientMessageTranscriptTranscriptType.self, forKey: .transcriptType)
        self.transcript = try container.decode(String.self, forKey: .transcript)
        self.interrupted = try container.decodeIfPresent(Bool.self, forKey: .interrupted)
        self.assistantId = try container.decodeIfPresent(String.self, forKey: .assistantId)
        self.assistantName = try container.decodeIfPresent(String.self, forKey: .assistantName)
        self.isFiltered = try container.decodeIfPresent(Bool.self, forKey: .isFiltered)
        self.detectedThreats = try container.decodeIfPresent([String].self, forKey: .detectedThreats)
        self.originalTranscript = try container.decodeIfPresent(String.self, forKey: .originalTranscript)
        self.confidence = try container.decodeIfPresent(Double.self, forKey: .confidence)
        self.confidenceSource = try container.decodeIfPresent(ClientMessageTranscriptConfidenceSource.self, forKey: .confidenceSource)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.phoneNumber, forKey: .phoneNumber)
        try container.encodeNullableIfPresent(self.assistantVersion, forKey: .assistantVersion)
        try container.encode(self.type, forKey: .type)
        try container.encodeIfPresent(self.detectedLanguages, forKey: .detectedLanguages)
        try container.encodeIfPresent(self.timestamp, forKey: .timestamp)
        try container.encodeIfPresent(self.call, forKey: .call)
        try container.encodeIfPresent(self.customer, forKey: .customer)
        try container.encodeIfPresent(self.assistant, forKey: .assistant)
        try container.encode(self.role, forKey: .role)
        try container.encode(self.transcriptType, forKey: .transcriptType)
        try container.encode(self.transcript, forKey: .transcript)
        try container.encodeIfPresent(self.interrupted, forKey: .interrupted)
        try container.encodeIfPresent(self.assistantId, forKey: .assistantId)
        try container.encodeIfPresent(self.assistantName, forKey: .assistantName)
        try container.encodeIfPresent(self.isFiltered, forKey: .isFiltered)
        try container.encodeIfPresent(self.detectedThreats, forKey: .detectedThreats)
        try container.encodeIfPresent(self.originalTranscript, forKey: .originalTranscript)
        try container.encodeIfPresent(self.confidence, forKey: .confidence)
        try container.encodeIfPresent(self.confidenceSource, forKey: .confidenceSource)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case phoneNumber
        case assistantVersion
        case type
        case detectedLanguages
        case timestamp
        case call
        case customer
        case assistant
        case role
        case transcriptType
        case transcript
        case interrupted
        case assistantId
        case assistantName
        case isFiltered
        case detectedThreats
        case originalTranscript
        case confidence
        case confidenceSource
    }
}