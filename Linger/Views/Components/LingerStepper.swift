import SwiftUI

struct LingerStepper: View {
    let label: String
    @Binding var value: Int
    let range: ClosedRange<Int>
    let unit: String

    var body: some View {
        HStack {
            Text(label)
                .font(.body)
                .foregroundStyle(Color.textPrimary)

            Spacer()

            HStack(spacing: Spacing.md) {
                Button {
                    if value > range.lowerBound { value -= 1 }
                } label: {
                    Image(systemName: "minus.circle")
                        .font(.title3)
                        .foregroundStyle(value > range.lowerBound ? Color.accent : Color.textTertiary)
                }
                .buttonStyle(.plain)

                Text("\(value) \(unit)")
                    .font(.body)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.textPrimary)
                    .monospacedDigit()

                Button {
                    if value < range.upperBound { value += 1 }
                } label: {
                    Image(systemName: "plus.circle")
                        .font(.title3)
                        .foregroundStyle(value < range.upperBound ? Color.accent : Color.textTertiary)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(Spacing.md)
        .background(Color.backgroundSecondary)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview("LingerStepper") {
    @Previewable @State var hours = 24
    LingerStepper(label: "Bekleme süresi", value: $hours, range: 1...168, unit: "saat")
        .padding(Spacing.lg)
        .background(Color.backgroundPrimary)
}
