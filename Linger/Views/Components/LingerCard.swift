import SwiftUI

struct LingerCard<Content: View>: View {
    @ViewBuilder let content: () -> Content

    var body: some View {
        content()
            .padding(Spacing.md)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.backgroundSecondary)
            .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview("LingerCard") {
    LingerCard {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("Spor ayakkabı")
                .font(.headline)
                .foregroundStyle(Color.textPrimary)
            Text("1.200 TL  •  2 saat sonra")
                .font(.subheadline)
                .foregroundStyle(Color.textSecondary)
        }
    }
    .padding(Spacing.lg)
    .background(Color.backgroundPrimary)
}
