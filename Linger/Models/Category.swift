import Foundation

enum Category: String, CaseIterable, Codable {
    case clothing
    case electronics
    case home
    case food
    case entertainment
    case beauty
    case other

    var symbolName: String {
        switch self {
        case .clothing: "tshirt"
        case .electronics: "laptopcomputer"
        case .home: "house"
        case .food: "fork.knife"
        case .entertainment: "play.rectangle"
        case .beauty: "sparkles"
        case .other: "square.grid.2x2"
        }
    }

    var displayName: String {
        String(localized: String.LocalizationValue(localizationKey))
    }

    var localizationKey: String {
        "category_\(rawValue)"
    }
}
