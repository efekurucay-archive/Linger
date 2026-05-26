import SwiftUI

struct DecisionView: View {
    @Environment(\.dismiss) private var dismiss
    let intent: PurchaseIntent

    @State private var showingResult = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    Text(intent.itemName)
                        .font(.title)
                        .foregroundStyle(Color.textPrimary)

                    Text(intent.amount.formattedCurrency(code: intent.currencyCode))
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.accent)
                        .minimumScaleFactor(0.5)
                        .lineLimit(1)
                }

                if let imageData = intent.imageData,
                   let uiImage = UIImage(data: imageData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text(intent.createdAt.relativeCreationText)
                        .font(.subheadline)
                        .foregroundStyle(Color.textSecondary)

                    if let category = intent.resolvedCategory {
                        HStack(spacing: Spacing.xs) {
                            Image(systemName: category.symbolName)
                                .font(.subheadline)
                                .fontWeight(.medium)
                            Text(category.displayName)
                                .font(.subheadline)
                        }
                        .foregroundStyle(Color.textSecondary)
                    }
                }

                if let note = intent.note, !note.isEmpty {
                    VStack(alignment: .leading, spacing: Spacing.xs) {
                        Text("decision_note_label")
                            .font(.subheadline)
                            .foregroundStyle(Color.textTertiary)

                        Text(note)
                            .font(.body)
                            .foregroundStyle(Color.textPrimary)
                            .padding(Spacing.md)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.backgroundSecondary)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }

                Spacer().frame(height: Spacing.md)

                LingerButton(String(localized: "decision_bought_button"), style: .secondary) {
                    intent.markDecision(.bought)
                    LiveActivityService.endActivity(for: intent.id)
                    HapticsService.light()
                    dismiss()
                }

                LingerButton(String(localized: "decision_skipped_button"), style: .primary) {
                    intent.markDecision(.skipped)
                    LiveActivityService.endActivity(for: intent.id)
                    HapticsService.success()
                    showingResult = true
                }
            }
            .padding(Spacing.lg)
        }
        .background(Color.backgroundPrimary)
        .navigationBarBackButtonHidden(showingResult)
        .fullScreenCover(isPresented: $showingResult) {
            DecisionResultView(
                amount: intent.amount,
                currencyCode: intent.currencyCode
            ) {
                showingResult = false
                dismiss()
            }
        }
    }
}
