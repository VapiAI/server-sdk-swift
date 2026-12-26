import Foundation

/// Resolution of web call video recordings. Defaults to `720p`.
/// Older web SDKs still use `720p` when retrying from the client.
public enum ArtifactPlanVideoRecordingResolution: String, Codable, Hashable, CaseIterable, Sendable {
    case sevenHundredTwentyP = "720p"
    case oneThousandEightyP = "1080p"
}