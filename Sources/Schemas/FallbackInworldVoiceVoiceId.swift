import Foundation

/// Available voices by language:
/// • en: Alex, Ashley, Craig, Deborah, Dennis, Edward, Elizabeth, Hades, Julia, Pixie, Mark, Olivia, Priya, Ronald, Sarah, Shaun, Theodore, Timothy, Wendy, Dominus, Hana, Clive, Carter, Blake, Luna
/// • zh: Yichen, Xiaoyin, Xinyi, Jing
/// • nl: Erik, Katrien, Lennart, Lore
/// • fr: Alain, Hélène, Mathieu, Étienne
/// • de: Johanna, Josef
/// • it: Gianni, Orietta
/// • ja: Asuka, Satoshi
/// • ko: Hyunwoo, Minji, Seojun, Yoona
/// • pl: Szymon, Wojciech
/// • pt: Heitor, Maitê
/// • es: Diego, Lupita, Miguel, Rafael
/// • ru: Svetlana, Elena, Dmitry, Nikolai
/// • hi: Riya, Manoj
/// • he: Yael, Oren
/// • ar: Nour, Omar
public enum FallbackInworldVoiceVoiceId: Codable, Hashable, Sendable {
    case fallbackInworldVoiceVoiceIdZero(FallbackInworldVoiceVoiceIdZero)
    case string(String)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(FallbackInworldVoiceVoiceIdZero.self) {
            self = .fallbackInworldVoiceVoiceIdZero(value)
        } else if let value = try? container.decode(String.self) {
            self = .string(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .fallbackInworldVoiceVoiceIdZero(let value):
            try container.encode(value)
        case .string(let value):
            try container.encode(value)
        }
    }
}