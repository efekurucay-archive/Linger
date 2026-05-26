import SwiftUI

struct CategoryBreakdown: View {
    let intents: [PurchaseIntent]
    let currencyCode: String

    private var breakdown: [(category: Category, amount: Double)] {
        var totals: [Category: Double] = [:]
        for intent in intents {
            guard intent.savedAmount > 0, let cat = intent.resolvedCategory else { continue }
            totals[cat, default: 0] += intent.savedAmount
        }
        return totals
            .map { (category: $0.key, amount: $0.value) }
            .sorted { $0.amount > $1.amount }
    }

    var body: some View {
        if !breakdown.isEmpty {
            VStack(alignment: .leading, spacing: Spacing.sm) {
                Text("stats_categories_title")
                    .font(.subheadline)
                    .foregroundStyle(Color.textSecondary)

                ForEach(breakdown, id: \.category) { item in
                    HStack {
                        Image(systemName: item.category.symbolName)
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundStyle(Color.accent)
                            .frame(width: 24)

                        Text(item.category.displayName)
                            .font(.body)
                            .foregroundStyle(Color.textPrimary)

                        Spacer()

                        Text(item.amount.formattedCurrency(code: currencyCode))
                            .font(.body)
                            .fontWeight(.medium)
                            .foregroundStyle(Color.textPrimary)
                    }
                    .padding(.vertical, Spacing.xs)
                }
            }
        }
    }
}
