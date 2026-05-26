import SwiftUI

struct DecisionResultView: View {
    @Environment(\.dismiss) private var dismiss
    let amount: Double
    let currencyCode: String

    @State private var appeared = false

    var body: some View {
        VStack(spacing: Spacing.lg) {
            Spacer()

            Image(systemName: "checkmark")
                .font(.system(size: 80))
                .foregroundStyle(Color.success)
                .scaleEffect(appeared ? 1 : 0.5)
                .opacity(appeared ? 1 : 0)
                .accessibilityHidden(true)

            Text("decision_result_title")
                .font(.title)
                .foregroundStyle(Color.textPrimary)
                .opacity(appeared ? 1 : 0)

            Text(String(format: String(localized: "decision_result_amount"), amount.formattedCurrency(code: currencyCode)))
                .font(.body)
                .foregroundStyle(Color.textSecondary)
                .opacity(appeared ? 1 : 0)

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.backgroundPrimary)
        .accessibilityElement(children: .combine)
        .onAppear {
            withAnimation(.spring(duration: 0.5, bounce: 0.3)) {
                appeared = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                dismiss()
            }
        }
    }
}
