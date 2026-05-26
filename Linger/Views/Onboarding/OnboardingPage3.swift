import SwiftUI

struct OnboardingPage3: View {
    let onStart: () -> Void

    var body: some View {
        OnboardingPageLayout(
            symbolName: "tray.full",
            titleKey: "onboarding_page3_title",
            bodyKey: "onboarding_page3_body"
        ) {
            LingerButton(String(localized: "onboarding_start_button"), style: .primary) {
                onStart()
            }
            .padding(.horizontal, Spacing.lg)
        }
    }
}
