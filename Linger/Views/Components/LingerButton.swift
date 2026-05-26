import SwiftUI

enum LingerButtonStyle {
    case primary
    case secondary
    case destructive
}

struct LingerButton: View {
    let title: String
    let style: LingerButtonStyle
    let action: () -> Void

    init(_ title: String, style: LingerButtonStyle = .primary, action: @escaping () -> Void) {
        self.title = title
        self.style = style
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.body)
                .fontWeight(.medium)
                .frame(maxWidth: .infinity)
                .padding(.vertical, Spacing.md)
                .foregroundStyle(foregroundColor)
                .background(backgroundColor)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay {
                    if style == .secondary {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.divider, lineWidth: 0.5)
                    }
                }
        }
        .buttonStyle(.plain)
    }

    private var foregroundColor: Color {
        switch style {
        case .primary: .white
        case .secondary: .textPrimary
        case .destructive: .white
        }
    }

    private var backgroundColor: Color {
        switch style {
        case .primary: .accent
        case .secondary: .backgroundSecondary
        case .destructive: .destructive
        }
    }
}

#Preview("LingerButton Variants") {
    VStack(spacing: Spacing.md) {
        LingerButton("Vazgeçtim", style: .primary) {}
        LingerButton("Aldım", style: .secondary) {}
        LingerButton("Tüm verileri sil", style: .destructive) {}
    }
    .padding(Spacing.lg)
    .background(Color.backgroundPrimary)
}
