
import Foundation

// MARK: - Your required types
public struct LangTag: Identifiable, Hashable, Codable {
    public var id: String { code }
    public let code: String          // BCP-47 if available (e.g. "bn", "yue-Hant", "zh-HK", "nv")
    public let name: String          // Display name
    public let region: Region        // Continent/subregion bucket
    public let aliases: [String]     // Search helpers (optional)
    public init(code: String, name: String, region: Region, aliases: [String] = []) {
        self.code = code; self.name = name; self.region = region; self.aliases = aliases
    }
}

public enum Region: String, CaseIterable, Codable, Hashable {
    case africa           = "Africa"
    case americasNorth    = "North America"
    case americasLatin    = "Latin America"
    case asiaWest         = "West Asia / Middle East"
    case asiaCentral      = "Central Asia"
    case asiaSouth        = "South Asia"
    case asiaSoutheast    = "Southeast Asia"
    case asiaEast         = "East Asia"
    case europe           = "Europe"
    case oceania          = "Oceania / Pacific"
}

// MARK: - Your required seed catalog (exact)
public let LanguageCatalog: [LangTag] = [
    .init(code: "bn", name: "Bengali",  region: .asiaSouth),
    .init(code: "hi", name: "Hindi",    region: .asiaSouth),
    .init(code: "ta", name: "Tamil",    region: .asiaSouth),
    .init(code: "te", name: "Telugu",   region: .asiaSouth),
    .init(code: "ml", name: "Malayalam",region: .asiaSouth),
    .init(code: "gu", name: "Gujarati", region: .asiaSouth),
    .init(code: "pa", name: "Punjabi",  region: .asiaSouth, aliases: ["Panjabi"]),
    .init(code: "ur", name: "Urdu",     region: .asiaSouth),
    .init(code: "en", name: "English",  region: .europe, aliases: ["US English","UK English"])
]

// Google Input Tools "itc" codes for Indic transliteration (exact)
public let ITCByLangCode: [String: String] = [
    "bn": "bn-t-i0-und",
    "hi": "hi-t-i0-und",
    "ta": "ta-t-i0-und",
    "te": "te-t-i0-und",
    "ml": "ml-t-i0-und",
    "gu": "gu-t-i0-und",
    "pa": "pa-t-i0-und",
    "ur": "ur-t-i0-und"
]
