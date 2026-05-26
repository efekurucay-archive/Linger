import SwiftUI

struct LingerTextField: View {
    let label: String
    @Binding var text: String
    var placeholder: String = ""
    var axis: Axis = .horizontal

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text(label)
                .font(.subheadline)
                .foregroundStyle(Color.textSecondary)

            TextField(placeholder, text: $text, axis: axis)
                .font(.body)
                .foregroundStyle(Color.textPrimary)
                .padding(Spacing.md)
                .background(Color.backgroundSecondary)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

#Preview("LingerTextField") {
    @Previewable @State var text = ""
    LingerTextField(label: "Ne almak istiyorsun?", text: $text, placeholder: "örn. Spor ayakkabı")
        .padding(Spacing.lg)
        .background(Color.backgroundPrimary)
}
