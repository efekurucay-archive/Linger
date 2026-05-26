import ActivityKit
import Foundation

struct LingerActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var remainingSeconds: Int
        var itemName: String
        var amount: Double
        var currencyCode: String
    }

    var intentID: String
}
