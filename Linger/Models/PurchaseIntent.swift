import SwiftData
import Foundation

@Model
final class PurchaseIntent {
    @Attribute(.unique) var id: UUID
    var itemName: String
    var amount: Double
    var currencyCode: String
    var category: String?
    var note: String?
    var imageData: Data?
    var createdAt: Date
    var decisionDate: Date
    var decision: String?
    var decidedAt: Date?

    init(
        itemName: String,
        amount: Double,
        currencyCode: String,
        category: String? = nil,
        note: String? = nil,
        imageData: Data? = nil,
        waitHours: Int = 24
    ) {
        self.id = UUID()
        self.itemName = itemName
        self.amount = amount
        self.currencyCode = currencyCode
        self.category = category
        self.note = note
        self.imageData = imageData
        self.createdAt = Date()
        self.decisionDate = Date().addingTimeInterval(TimeInterval(waitHours * 3600))
    }
}
