import Foundation

/// The delegated reasoning model. Omit to use GPT-5.6 Terra.
public enum OpenAiReasonerModel: String, Codable, Hashable, CaseIterable, Sendable {
    case gpt56Sol = "gpt-5.6-sol"
    case gpt56Terra = "gpt-5.6-terra"
    case gpt56Luna = "gpt-5.6-luna"
    case gpt62Sol = "gpt-6.2-sol"
    case gpt61Terra = "gpt-6.1-terra"
    case gpt6Luna = "gpt-6-luna"
}