import Foundation

public enum CreateAssistantDraftDtoServerMessagesItem: String, Codable, Hashable, CaseIterable, Sendable {
    case assistantStarted = "assistant.started"
    case assistantSpeechStarted = "assistant.speechStarted"
    case conversationUpdate = "conversation-update"
    case endOfCallReport = "end-of-call-report"
    case functionCall = "function-call"
    case hang
    case languageChanged = "language-changed"
    case languageChangeDetected = "language-change-detected"
    case modelOutput = "model-output"
    case phoneCallControl = "phone-call-control"
    case providerFailed = "provider.failed"
    case speechUpdate = "speech-update"
    case statusUpdate = "status-update"
    case transcript
    case transcriptTranscriptTypeFinal = "transcript[transcriptType=\"final\"]"
    case toolCalls = "tool-calls"
    case toolCompleted = "tool.completed"
    case transferDestinationRequest = "transfer-destination-request"
    case handoffDestinationRequest = "handoff-destination-request"
    case transferUpdate = "transfer-update"
    case userInterrupted = "user-interrupted"
    case voiceInput = "voice-input"
    case chatCreated = "chat.created"
    case chatDeleted = "chat.deleted"
    case sessionCreated = "session.created"
    case sessionUpdated = "session.updated"
    case sessionDeleted = "session.deleted"
    case callDeleted = "call.deleted"
    case callDeleteFailed = "call.delete.failed"
    case callArtifactUpload = "call.artifact.upload"
}