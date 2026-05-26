import SwiftUI

struct DesignSystemPreview: View {
    @State private var textValue = ""
    @State private var noteValue = "Spor salonu için lazım"
    @State private var stepperValue = 24

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                colorSection
                typographySection
                buttonSection
                cardSection
                textFieldSection
                stepperSection
            }
            .padding(Spacing.lg)
        }
        .background(Color.backgroundPrimary)
    }

    private var colorSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("Renkler")
                .font(.title2)
                .foregroundStyle(Color.textPrimary)

            HStack(spacing: Spacing.sm) {
                colorSwatch("BG1", Color.backgroundPrimary)
                colorSwatch("BG2", Color.backgroundSecondary)
                colorSwatch("Accent", Color.accent)
                colorSwatch("Success", Color.success)
                colorSwatch("Destr.", Color.destructive)
            }

            HStack(spacing: Spacing.sm) {
                colorSwatch("Text1", Color.textPrimary)
                colorSwatch("Text2", Color.textSecondary)
                colorSwatch("Text3", Color.textTertiary)
                colorSwatch("Divider", Color.divider)
            }
        }
    }

    private func colorSwatch(_ name: String, _ color: Color) -> some View {
        VStack(spacing: Spacing.xs) {
            RoundedRectangle(cornerRadius: 8)
                .fill(color)
                .frame(width: 50, height: 50)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.divider, lineWidth: 0.5)
                )
            Text(name)
                .font(.caption2)
                .foregroundStyle(Color.textSecondary)
        }
    }

    private var typographySection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("Tipografi")
                .font(.title2)
                .foregroundStyle(Color.textPrimary)

            Text("4.300 TL").font(.largeTitle).foregroundStyle(Color.accent)
            Text("Sheet başlığı").font(.title).foregroundStyle(Color.textPrimary)
            Text("Liste item başlığı").font(.headline).foregroundStyle(Color.textPrimary)
            Text("Ana metin").font(.body).foregroundStyle(Color.textPrimary)
            Text("Açıklama metni").font(.callout).foregroundStyle(Color.textSecondary)
            Text("Tarih, meta bilgi").font(.subheadline).foregroundStyle(Color.textSecondary)
            Text("Footer, küçük not").font(.caption).foregroundStyle(Color.textTertiary)
        }
    }

    private var buttonSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("Butonlar")
                .font(.title2)
                .foregroundStyle(Color.textPrimary)

            LingerButton("Vazgeçtim", style: .primary) {}
            LingerButton("Aldım", style: .secondary) {}
            LingerButton("Tüm verileri sil", style: .destructive) {}
        }
    }

    private var cardSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("Kart")
                .font(.title2)
                .foregroundStyle(Color.textPrimary)

            LingerCard {
                HStack {
                    Image(systemName: "tshirt")
                        .font(.body)
                        .foregroundStyle(Color.accent)

                    VStack(alignment: .leading, spacing: Spacing.xs) {
                        Text("Spor ayakkabı")
                            .font(.headline)
                            .foregroundStyle(Color.textPrimary)
                        Text("1.200 TL  •  2 saat sonra")
                            .font(.subheadline)
                            .foregroundStyle(Color.textSecondary)
                    }
                }
            }
        }
    }

    private var textFieldSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("Text Field")
                .font(.title2)
                .foregroundStyle(Color.textPrimary)

            LingerTextField(label: "Ne almak istiyorsun?", text: $textValue, placeholder: "örn. Spor ayakkabı")
            LingerTextField(label: "Not (opsiyonel)", text: $noteValue, axis: .vertical)
        }
    }

    private var stepperSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("Stepper")
                .font(.title2)
                .foregroundStyle(Color.textPrimary)

            LingerStepper(label: "Bekleme süresi", value: $stepperValue, range: 1...168, unit: "saat")
        }
    }
}

#Preview("Design System") {
    DesignSystemPreview()
}

#Preview("Design System (Dark)") {
    DesignSystemPreview()
        .preferredColorScheme(.dark)
}
