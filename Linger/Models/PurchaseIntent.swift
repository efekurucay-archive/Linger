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

    var isPending: Bool {
        decision == nil
    }

    var isReadyForDecision: Bool {
        isPending && Date() >= decisionDate
    }

    var resolvedDecision: Decision? {
        guard let decision else { return nil }
        return Decision(rawValue: decision)
    }

    var resolvedCategory: Category? {
        guard let category else { return nil }
        return Category(rawValue: category)
    }

    var savedAmount: Double {
        guard resolvedDecision == .skipped || resolvedDecision == .expired else { return 0 }
        return amount
    }

    func markDecision(_ value: Decision) {
        decision = value.rawValue
        decidedAt = Date()
    }
}
