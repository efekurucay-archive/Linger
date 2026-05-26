import SwiftUI
import StoreKit

struct PaywallView: View {
    @Environment(\.dismiss) private var dismiss
    private let storeService = StoreService.shared

    @State private var isLoading = true
    @State private var isPurchasing = false

    private var product: Product? {
        storeService.products.first
    }

    var body: some View {
        VStack(spacing: Spacing.lg) {
            HStack {
                Spacer()
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .font(.body)
                        .fontWeight(.medium)
                        .foregroundStyle(Color.textSecondary)
                        .frame(width: 32, height: 32)
                }
            }
            .padding(.horizontal, Spacing.lg)

            Spacer()

            Image(systemName: "hourglass")
                .font(.system(size: 48))
                .foregroundStyle(Color.accent)

            Text("paywall_title")
                .font(.title)
                .foregroundStyle(Color.textPrimary)

            Text("paywall_subtitle")
                .font(.subheadline)
                .foregroundStyle(Color.textSecondary)

            VStack(alignment: .leading, spacing: Spacing.md) {
                PaywallFeatureRow(titleKey: "paywall_feature_unlimited")
                PaywallFeatureRow(titleKey: "paywall_feature_flexible")
                PaywallFeatureRow(titleKey: "paywall_feature_icloud")
                PaywallFeatureRow(titleKey: "paywall_feature_stats")
                PaywallFeatureRow(titleKey: "paywall_feature_future")
            }
            .padding(.vertical, Spacing.lg)

            Spacer()

            if isLoading {
                ProgressView()
            } else if let product {
                purchaseButton(product)
            }

            Button {
                Task {
                    await storeService.restore()
                    if storeService.isPremium {
                        HapticsService.success()
                        dismiss()
                    }
                }
            } label: {
                Text("paywall_restore")
                    .font(.subheadline)
                    .foregroundStyle(Color.textSecondary)
            }

            HStack(spacing: Spacing.md) {
                if let privacyURL = URL(string: "https://gist.github.com/efekurucay/a7ce94300c47c6f330702b91601fc341") {
                    Link(String(localized: "about_privacy"), destination: privacyURL)
                }
                Text("·")
                if let termsURL = URL(string: "https://gist.github.com/efekurucay/c1a1a9dc31b57d73c4aaaca47e1710f5") {
                    Link(String(localized: "about_terms"), destination: termsURL)
                }
            }
            .font(.caption)
            .foregroundStyle(Color.textTertiary)
            .padding(.bottom, Spacing.lg)
        }
        .background(Color.backgroundPrimary)
        .task {
            await storeService.loadProducts()
            isLoading = false
        }
    }

    private func purchaseButton(_ product: Product) -> some View {
        Button {
            guard !isPurchasing else { return }
            isPurchasing = true
            Task {
                let success = await storeService.purchase(product)
                isPurchasing = false
                if success {
                    HapticsService.success()
                    dismiss()
                }
            }
        } label: {
            VStack(spacing: Spacing.xs) {
                Text("paywall_purchase_label")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.8))

                Text(product.displayPrice)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)

                Text("paywall_purchase_button")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.8))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, Spacing.md)
            .background(Color.accent)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .opacity(isPurchasing ? 0.6 : 1)
        }
        .buttonStyle(.plain)
        .disabled(isPurchasing)
        .padding(.horizontal, Spacing.lg)
    }
}
