import SwiftUI

struct IntentRowView: View {
    let intent: PurchaseIntent

    var body: some View {
        LingerCard {
            HStack(spacing: Spacing.md) {
                if let category = intent.resolvedCategory {
                    Image(systemName: category.symbolName)
                        .font(.body)
                        .fontWeight(.medium)
                        .foregroundStyle(Color.accent)
                        .frame(width: 32)
                        .accessibilityHidden(true)
                }

                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text(intent.itemName)
                        .font(.headline)
                        .foregroundStyle(Color.textPrimary)
                        .lineLimit(2)

                    HStack(spacing: Spacing.xs) {
                        Text(intent.amount.formattedCurrency(code: intent.currencyCode))
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundStyle(Color.textPrimary)

                        Text("•")
                            .font(.subheadline)
                            .foregroundStyle(Color.textTertiary)
                            .accessibilityHidden(true)

                        Text(intent.decisionDate.timeRemainingText)
                            .font(.subheadline)
                            .foregroundStyle(Color.textSecondary)
                    }
                }

                Spacer()

                if intent.isReadyForDecision {
                    Circle()
                        .fill(Color.accent)
                        .frame(width: 8, height: 8)
                        .accessibilityLabel(Text("home_time_ready"))
                }
            }
        }
        .accessibilityElement(children: .combine)
    }
}
