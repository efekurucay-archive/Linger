import Testing
import Foundation
@testable import Linger

struct ModelTests {
    @Test func purchaseIntentDefaultDecisionDate() {
        let intent = PurchaseIntent(itemName: "Test", amount: 100, currencyCode: "USD")
        let expected = intent.createdAt.addingTimeInterval(24 * 3600)
        let diff = abs(intent.decisionDate.timeIntervalSince(expected))
        #expect(diff < 1)
    }

    @Test func purchaseIntentCustomWaitHours() {
        let intent = PurchaseIntent(itemName: "Test", amount: 50, currencyCode: "TRY", waitHours: 48)
        let expected = intent.createdAt.addingTimeInterval(48 * 3600)
        let diff = abs(intent.decisionDate.timeIntervalSince(expected))
        #expect(diff < 1)
    }

    @Test func purchaseIntentIsPending() {
        let intent = PurchaseIntent(itemName: "Test", amount: 100, currencyCode: "USD")
        #expect(intent.isPending)
        intent.markDecision(.bought)
        #expect(!intent.isPending)
    }

    @Test func purchaseIntentSavedAmount() {
        let intent = PurchaseIntent(itemName: "Test", amount: 250, currencyCode: "EUR")

        #expect(intent.savedAmount == 0)

        intent.markDecision(.bought)
        #expect(intent.savedAmount == 0)

        intent.decision = Decision.skipped.rawValue
        #expect(intent.savedAmount == 250)

        intent.decision = Decision.expired.rawValue
        #expect(intent.savedAmount == 250)
    }

    @Test func purchaseIntentMarkDecision() {
        let intent = PurchaseIntent(itemName: "Test", amount: 100, currencyCode: "USD")
        #expect(intent.decidedAt == nil)

        intent.markDecision(.skipped)
        #expect(intent.resolvedDecision == .skipped)
        #expect(intent.decidedAt != nil)
    }

    @Test func purchaseIntentResolvedCategory() {
        let intent = PurchaseIntent(itemName: "Test", amount: 100, currencyCode: "USD", category: "clothing")
        #expect(intent.resolvedCategory == .clothing)

        let noCategory = PurchaseIntent(itemName: "Test", amount: 100, currencyCode: "USD")
        #expect(noCategory.resolvedCategory == nil)
    }

    @Test func decisionRawValues() {
        #expect(Decision.bought.rawValue == "bought")
        #expect(Decision.skipped.rawValue == "skipped")
        #expect(Decision.expired.rawValue == "expired")
    }

    @Test func categorySymbolNames() {
        #expect(Category.clothing.symbolName == "tshirt")
        #expect(Category.electronics.symbolName == "laptopcomputer")
        #expect(Category.home.symbolName == "house")
        #expect(Category.food.symbolName == "fork.knife")
        #expect(Category.entertainment.symbolName == "play.rectangle")
        #expect(Category.beauty.symbolName == "sparkles")
        #expect(Category.other.symbolName == "square.grid.2x2")
    }

    @Test func categoryCaseCount() {
        #expect(Category.allCases.count == 7)
    }

    @Test func defaultCurrencyCode() {
        let code = Double.defaultCurrencyCode
        #expect(!code.isEmpty)
        #expect(code.count == 3)
    }

    @Test func currencyFormatting() {
        let formatted = 1200.0.formattedCurrency(code: "USD")
        #expect(formatted.contains("1"))
        #expect(formatted.contains("200"))
    }
}
