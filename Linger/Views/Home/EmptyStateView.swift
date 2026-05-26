import SwiftUI

struct EmptyStateView: View {
    var body: some View {
        VStack(spacing: Spacing.md) {
            Spacer()

            Text("home_empty_title")
                .font(.body)
                .foregroundStyle(Color.textSecondary)

            Text("home_empty_subtitle")
                .font(.subheadline)
                .foregroundStyle(Color.textTertiary)

            Spacer()
        }
        .frame(maxWidth: .infinity)
    }
}
