import SwiftUI

struct CategoryPicker: View {
    @Binding var selected: Category?

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("add_category_label", tableName: nil)
                .font(.subheadline)
                .foregroundStyle(Color.textSecondary)

            HStack(spacing: Spacing.sm) {
                ForEach(Category.allCases, id: \.self) { category in
                    Button {
                        if selected == category {
                            selected = nil
                        } else {
                            selected = category
                        }
                    } label: {
                        Image(systemName: category.symbolName)
                            .font(.body)
                            .fontWeight(.medium)
                            .frame(width: 40, height: 40)
                            .foregroundStyle(selected == category ? .white : Color.textSecondary)
                            .background(selected == category ? Color.accent : Color.backgroundSecondary)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(category.displayName)
                }
            }
        }
    }
}

#Preview("CategoryPicker") {
    @Previewable @State var selected: Category? = .clothing
    CategoryPicker(selected: $selected)
        .padding(Spacing.lg)
        .background(Color.backgroundPrimary)
}
