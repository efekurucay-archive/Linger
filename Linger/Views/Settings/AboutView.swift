import SwiftUI

struct AboutView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    Text("about_what_title")
                        .font(.title2)
                        .fontWeight(.medium)
                        .foregroundStyle(Color.textPrimary)

                    Text("about_what_body")
                        .font(.body)
                        .foregroundStyle(Color.textSecondary)
                }

                Rectangle()
                    .fill(Color.divider)
                    .frame(height: 0.5)

                VStack(alignment: .leading, spacing: Spacing.sm) {
                    Text("about_philosophy_title")
                        .font(.title2)
                        .fontWeight(.medium)
                        .foregroundStyle(Color.textPrimary)

                    Text("about_philosophy_body")
                        .font(.body)
                        .foregroundStyle(Color.textSecondary)
                }

                Rectangle()
                    .fill(Color.divider)
                    .frame(height: 0.5)

                VStack(spacing: Spacing.md) {
                    aboutLink("about_privacy", systemImage: "lock.shield", urlString: "https://gist.github.com/efekurucay/a7ce94300c47c6f330702b91601fc341")
                    aboutLink("about_terms", systemImage: "doc.text", urlString: "https://gist.github.com/efekurucay/c1a1a9dc31b57d73c4aaaca47e1710f5")
                    aboutLink("about_contact", systemImage: "envelope", urlString: "mailto:contact@efekurucay.com")
                }
            }
            .padding(Spacing.lg)
        }
        .background(Color.backgroundPrimary)
        .navigationTitle(Text("settings_about"))
        .navigationBarTitleDisplayMode(.inline)
    }

    private func aboutLink(_ titleKey: LocalizedStringKey, systemImage: String, urlString: String) -> some View {
        Button {
            if let url = URL(string: urlString) {
                UIApplication.shared.open(url)
            }
        } label: {
            HStack {
                Image(systemName: systemImage)
                    .font(.body)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.accent)
                    .frame(width: 28)

                Text(titleKey)
                    .font(.body)
                    .foregroundStyle(Color.textPrimary)

                Spacer()

                Image(systemName: "arrow.up.right")
                    .font(.caption)
                    .foregroundStyle(Color.textTertiary)
            }
            .padding(Spacing.md)
            .background(Color.backgroundSecondary)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }
}
