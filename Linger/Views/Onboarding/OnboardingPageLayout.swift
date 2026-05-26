import SwiftUI

struct OnboardingPageLayout<Footer: View>: View {
    let symbolName: String
    let titleKey: LocalizedStringKey
    let bodyKey: LocalizedStringKey
    @ViewBuilder let footer: () -> Footer

    init(
        symbolName: String,
        titleKey: LocalizedStringKey,
        bodyKey: LocalizedStringKey,
        @ViewBuilder footer: @escaping () -> Footer = { EmptyView() }
    ) {
        self.symbolName = symbolName
        self.titleKey = titleKey
        self.bodyKey = bodyKey
        self.footer = footer
    }

    var body: some View {
        VStack(spacing: Spacing.lg) {
            Spacer()

            Image(systemName: symbolName)
                .font(.system(size: 60))
                .foregroundStyle(Color.accent)
                .padding(.bottom, Spacing.sm)
                .accessibilityHidden(true)

            Text(titleKey)
                .font(.title)
                .foregroundStyle(Color.textPrimary)
                .multilineTextAlignment(.center)

            Text(bodyKey)
                .font(.body)
                .foregroundStyle(Color.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, Spacing.xl)

            Spacer()

            footer()
                .padding(.bottom, Spacing.xxl)
        }
        .frame(maxWidth: .infinity)
    }
}
