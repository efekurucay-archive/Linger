import SwiftUI
import SwiftData

struct HeaderView: View {
    let savedAmount: Double
    let currencyCode: String
    var onDetailTap: (() -> Void)?

    var body: some View {
        Button {
            onDetailTap?()
        } label: {
            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    Text("home_saved_this_month")
                        .font(.subheadline)
                        .foregroundStyle(Color.textSecondary)

                    Text(savedAmount.formattedCurrency(code: currencyCode))
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.accent)
                        .minimumScaleFactor(0.5)
                        .lineLimit(1)
                }

                Spacer()

                if onDetailTap != nil {
                    Image(systemName: "chevron.right")
                        .font(.subheadline)
                        .foregroundStyle(Color.textTertiary)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom, Spacing.md)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityHint(onDetailTap != nil ? Text("stats_title") : Text(""))
    }
}
