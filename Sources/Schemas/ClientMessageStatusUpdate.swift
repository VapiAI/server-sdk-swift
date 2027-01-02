import Foundation

public struct ClientMessageStatusUpdate: Codable, Hashable, Sendable {
    /// This is the phone number that the message is associated with.
    public let phoneNumber: ClientMessageStatusUpdatePhoneNumber?
    /// This is the version label (e.g. `v3`) of the assistant the call was
    /// configured with. `null` for inline assistants, squad/workflow calls,
    /// pre-resolution assistant-request messages, and orgs not on
    /// assistant versioning.
    public let assistantVersion: Nullable<String>?
    /// This is the type of the message. "status-update" is sent whenever the `call.status` changes.
    public let type: ClientMessageStatusUpdateType
    /// This is the status of the call.
    public let status: ClientMessageStatusUpdateStatus
    /// This is the reason the call ended. This is only sent if the status is "ended".
    public let endedReason: ClientMessageStatusUpdateEndedReason?
    /// These are the conversation messages of the call. This is only sent if the status is "forwarding".
    public let messages: [ClientMessageStatusUpdateMessagesItem]?
    /// These are the conversation messages of the call. This is only sent if the status is "forwarding".
    public let messagesOpenAiFormatted: [OpenAiMessage]?
    /// This is the destination the call is being transferred to. This is only sent if the status is "forwarding".
    public let destination: ClientMessageStatusUpdateDestination?
    /// This is the timestamp of the message.
    public let timestamp: Double?
    /// This is the call that the message is associated with.
    public let call: Call?
    /// This is the customer that the message is associated with.
    public let customer: CreateCustomerDto?
    /// This is the assistant that the message is associated with.
    public let assistant: CreateAssistantDto?
    /// This is the transcript of the call. This is only sent if the status is "forwarding".
    public let transcript: String?
    /// This is the summary of the call. This is only sent if the status is "forwarding".
    public let summary: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        phoneNumber: ClientMessageStatusUpdatePhoneNumber? = nil,
        assistantVersion: Nullable<String>? = nil,
        type: ClientMessageStatusUpdateType,
        status: ClientMessageStatusUpdateStatus,
        endedReason: ClientMessageStatusUpdateEndedReason? = nil,
        messages: [ClientMessageStatusUpdateMessagesItem]? = nil,
        messagesOpenAiFormatted: [OpenAiMessage]? = nil,
        destination: ClientMessageStatusUpdateDestination? = nil,
        timestamp: Double? = nil,
        call: Call? = nil,
        customer: CreateCustomerDto? = nil,
        assistant: CreateAssistantDto? = nil,
        transcript: String? = nil,
        summary: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.phoneNumber = phoneNumber
        self.assistantVersion = assistantVersion
        self.type = type
        self.status = status
        self.endedReason = endedReason
        self.messages = messages
        self.messagesOpenAiFormatted = messagesOpenAiFormatted
        self.destination = destination
        self.timestamp = timestamp
        self.call = call
        self.customer = customer
        self.assistant = assistant
        self.transcript = transcript
        self.summary = summary
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.phoneNumber = try container.decodeIfPresent(ClientMessageStatusUpdatePhoneNumber.self, forKey: .phoneNumber)
        self.assistantVersion = try container.decodeNullableIfPresent(String.self, forKey: .assistantVersion)
        self.type = try container.decode(ClientMessageStatusUpdateType.self, forKey: .type)
        self.status = try container.decode(ClientMessageStatusUpdateStatus.self, forKey: .status)
        self.endedReason = try container.decodeIfPresent(ClientMessageStatusUpdateEndedReason.self, forKey: .endedReason)
        self.messages = try container.decodeIfPresent([ClientMessageStatusUpdateMessagesItem].self, forKey: .messages)
        self.messagesOpenAiFormatted = try container.decodeIfPresent([OpenAiMessage].self, forKey: .messagesOpenAiFormatted)
        self.destination = try container.decodeIfPresent(ClientMessageStatusUpdateDestination.self, forKey: .destination)
        self.timestamp = try container.decodeIfPresent(Double.self, forKey: .timestamp)
        self.call = try container.decodeIfPresent(Call.self, forKey: .call)
        self.customer = try container.decodeIfPresent(CreateCustomerDto.self, forKey: .customer)
        self.assistant = try container.decodeIfPresent(CreateAssistantDto.self, forKey: .assistant)
        self.transcript = try container.decodeIfPresent(String.self, forKey: .transcript)
        self.summary = try container.decodeIfPresent(String.self, forKey: .summary)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.phoneNumber, forKey: .phoneNumber)
        try container.encodeNullableIfPresent(self.assistantVersion, forKey: .assistantVersion)
        try container.encode(self.type, forKey: .type)
        try container.encode(self.status, forKey: .status)
        try container.encodeIfPresent(self.endedReason, forKey: .endedReason)
        try container.encodeIfPresent(self.messages, forKey: .messages)
        try container.encodeIfPresent(self.messagesOpenAiFormatted, forKey: .messagesOpenAiFormatted)
        try container.encodeIfPresent(self.destination, forKey: .destination)
        try container.encodeIfPresent(self.timestamp, forKey: .timestamp)
        try container.encodeIfPresent(self.call, forKey: .call)
        try container.encodeIfPresent(self.customer, forKey: .customer)
        try container.encodeIfPresent(self.assistant, forKey: .assistant)
        try container.encodeIfPresent(self.transcript, forKey: .transcript)
        try container.encodeIfPresent(self.summary, forKey: .summary)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case phoneNumber
        case assistantVersion
        case type
        case status
        case endedReason
        case messages
        case messagesOpenAiFormatted = "messagesOpenAIFormatted"
        case destination
        case timestamp
        case call
        case customer
        case assistant
        case transcript
        case summary
    }
}