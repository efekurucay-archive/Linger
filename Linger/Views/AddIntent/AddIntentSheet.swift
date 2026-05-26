import SwiftUI
import SwiftData

struct AddIntentSheet: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @Query private var allIntents: [PurchaseIntent]

    @State private var itemName = ""
    @State private var amountText = ""
    @State private var selectedCategory: Category?
    @State private var note = ""
    @State private var waitHours = 24
    @State private var showingPaywall = false

    private let storeService = StoreService.shared

    private var amount: Double {
        Double(amountText.replacingOccurrences(of: ",", with: ".")) ?? 0
    }

    private var isValid: Bool {
        !itemName.trimmingCharacters(in: .whitespaces).isEmpty
        && itemName.count <= 80
        && amount > 0
        && note.count <= 280
    }

    private var intentsThisMonth: Int {
        let startOfMonth = Date.startOfCurrentMonth()
        return allIntents.filter { $0.createdAt >= startOfMonth }.count
    }

    private var currencyCode: String {
        allIntents.first?.currencyCode ?? Double.defaultCurrencyCode
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.lg) {
                    LingerTextField(
                        label: String(localized: "add_question"),
                        text: $itemName,
                        placeholder: String(localized: "add_placeholder")
                    )
                    .onChange(of: itemName) {
                        if itemName.count > 80 {
                            itemName = String(itemName.prefix(80))
                        }
                    }

                    amountField

                    CategoryPicker(selected: $selectedCategory)

                    LingerTextField(
                        label: String(localized: "add_note_label"),
                        text: $note,
                        axis: .vertical
                    )
                    .onChange(of: note) {
                        if note.count > 280 {
                            note = String(note.prefix(280))
                        }
                    }

                    if storeService.isPremium {
                        LingerStepper(
                            label: String(localized: "add_wait_duration"),
                            value: $waitHours,
                            range: 1...168,
                            unit: String(localized: "add_wait_unit")
                        )
                    } else {
                        HStack {
                            Text("add_wait_duration")
                                .font(.body)
                                .foregroundStyle(Color.textPrimary)
                            Spacer()
                            Text(String(format: String(localized: "add_wait_fixed"), 24))
                                .font(.body)
                                .foregroundStyle(Color.textSecondary)
                        }
                        .padding(Spacing.md)
                        .background(Color.backgroundSecondary)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
                .padding(Spacing.lg)
            }
            .background(Color.backgroundPrimary)
            .navigationTitle(Text("add_title"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(String(localized: "add_cancel")) {
                        dismiss()
                    }
                    .foregroundStyle(Color.textSecondary)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(String(localized: "add_submit")) {
                        submit()
                    }
                    .fontWeight(.medium)
                    .foregroundStyle(isValid ? Color.accent : Color.textTertiary)
                    .disabled(!isValid)
                }
            }
            .fullScreenCover(isPresented: $showingPaywall) {
                PaywallView()
            }
        }
    }

    private var amountField: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("add_amount_label")
                .font(.subheadline)
                .foregroundStyle(Color.textSecondary)

            HStack {
                TextField("0", text: $amountText)
                    .font(.body)
                    .foregroundStyle(Color.textPrimary)
                    .keyboardType(.decimalPad)

                Text(currencyCode)
                    .font(.body)
                    .foregroundStyle(Color.textTertiary)
            }
            .padding(Spacing.md)
            .background(Color.backgroundSecondary)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }

    private func submit() {
        guard isValid else { return }

        if !storeService.isPremium && intentsThisMonth >= 5 {
            showingPaywall = true
            return
        }

        let intent = PurchaseIntent(
            itemName: itemName.trimmingCharacters(in: .whitespaces),
            amount: amount,
            currencyCode: currencyCode,
            category: selectedCategory?.rawValue,
            note: note.trimmingCharacters(in: .whitespaces).isEmpty ? nil : note.trimmingCharacters(in: .whitespaces),
            waitHours: storeService.isPremium ? waitHours : 24
        )

        modelContext.insert(intent)
        NotificationService.scheduleReminder(for: intent)
        LiveActivityService.startActivity(for: intent)
        HapticsService.light()

        Task {
            let isFirstIntent = allIntents.isEmpty
            if isFirstIntent {
                _ = await NotificationService.requestPermission()
            }
        }

        dismiss()
    }
}
