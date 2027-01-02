import Foundation

/// How ElevenLabs commits transcripts. Defaults to turn_prediction for scribe_v3_live and vad for other models.
/// turn_prediction lets ElevenLabs' turn model decide the end of a turn (scribe_v3_live only).
/// VAD parameters still apply as a silence fallback with turn_prediction.
/// An explicit startSpeakingPlan.smartEndpointingPlan or enabled legacy smartEndpointingEnabled takes precedence over native turn endpointing.
/// When native turn endpointing is active, startSpeakingPlan.customEndpointingRules and transcriptionEndpointingPlan delays are bypassed.
/// Member/squad overrides inherit the model; if the effective model is not scribe_v3_live, an inherited native strategy is normalized to vad.
public enum FallbackElevenLabsTranscriberCommitStrategy: String, Codable, Hashable, CaseIterable, Sendable {
    case vad
    case turnPrediction = "turn_prediction"
}