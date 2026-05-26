import SwiftUI

struct PaywallFeatureRow: View {
    let titleKey: LocalizedStringKey

    var body: some View {
        HStack(spacing: Spacing.sm) {
            Image(systemName: "checkmark")
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(Color.accent)

            Text(titleKey)
                .font(.body)
                .foregroundStyle(Color.textPrimary)
        }
    }
}
