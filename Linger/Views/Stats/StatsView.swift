import SwiftUI
import SwiftData

enum StatsPeriod: String, CaseIterable {
    case allTime
    case thisYear
    case thisMonth
    case thisWeek

    var displayKey: String {
        switch self {
        case .allTime: "stats_section_all_time"
        case .thisYear: "stats_section_this_year"
        case .thisMonth: "stats_section_this_month"
        case .thisWeek: "stats_section_this_week"
        }
    }

    var startDate: Date? {
        switch self {
        case .allTime: nil
        case .thisYear: Date.startOfCurrentYear()
        case .thisMonth: Date.startOfCurrentMonth()
        case .thisWeek: Date.startOfCurrentWeek()
        }
    }
}

struct StatsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(
        filter: #Predicate<PurchaseIntent> { $0.decision != nil }
    ) private var decidedIntents: [PurchaseIntent]

    @State private var selectedPeriod: StatsPeriod = .thisMonth
    @State private var intentToConvert: PurchaseIntent?

    private var filteredIntents: [PurchaseIntent] {
        guard let start = selectedPeriod.startDate else { return decidedIntents }
        return decidedIntents.filter { $0.decidedAt ?? .distantPast >= start }
    }

    private var totalSaved: Double {
        filteredIntents.reduce(0) { $0 + $1.savedAmount }
    }

    private var skippedCount: Int {
        filteredIntents.filter { $0.resolvedDecision == .skipped || $0.resolvedDecision == .expired }.count
    }

    private var boughtCount: Int {
        filteredIntents.filter { $0.resolvedDecision == .bought }.count
    }

    private var currencyCode: String {
        decidedIntents.first?.currencyCode ?? Double.defaultCurrencyCode
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                periodPicker
                savedSection
                summarySection
                CategoryBreakdown(intents: filteredIntents, currencyCode: currencyCode)
                historySection
            }
            .padding(Spacing.lg)
        }
        .background(Color.backgroundPrimary)
        .navigationTitle(Text("stats_title"))
        .navigationBarTitleDisplayMode(.inline)
        .alert("stats_convert_title", isPresented: Binding(
            get: { intentToConvert != nil },
            set: { if !$0 { intentToConvert = nil } }
        )) {
            Button(String(localized: "stats_convert_confirm"), role: .destructive) {
                if let intent = intentToConvert {
                    intent.markDecision(.bought)
                    intentToConvert = nil
                }
            }
            Button(String(localized: "add_cancel"), role: .cancel) {
                intentToConvert = nil
            }
        } message: {
            if let intent = intentToConvert {
                Text(String(format: String(localized: "stats_convert_message"),
                            intent.itemName,
                            intent.amount.formattedCurrency(code: intent.currencyCode)))
            }
        }
    }

    private var periodPicker: some View {
        Picker("", selection: $selectedPeriod) {
            ForEach(StatsPeriod.allCases, id: \.self) { period in
                Text(LocalizedStringKey(period.displayKey))
                    .tag(period)
            }
        }
        .pickerStyle(.segmented)
    }

    private var savedSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("stats_total_saved")
                .font(.subheadline)
                .foregroundStyle(Color.textSecondary)

            Text(totalSaved.formattedCurrency(code: currencyCode))
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(Color.accent)
                .minimumScaleFactor(0.5)
                .lineLimit(1)
        }
    }

    private var summarySection: some View {
        Group {
            if filteredIntents.isEmpty {
                VStack(spacing: Spacing.sm) {
                    Image(systemName: "chart.bar")
                        .font(.system(size: 32))
                        .foregroundStyle(Color.textTertiary)
                    Text("stats_empty")
                        .font(.body)
                        .foregroundStyle(Color.textTertiary)
                    Text("stats_empty_hint")
                        .font(.subheadline)
                        .foregroundStyle(Color.textTertiary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, Spacing.xl)
            } else {
                Text(String(format: String(localized: "stats_decisions_summary"), skippedCount, boughtCount))
                    .font(.body)
                    .foregroundStyle(Color.textSecondary)
            }
        }
    }

    private var historySection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("stats_history_title")
                .font(.subheadline)
                .foregroundStyle(Color.textSecondary)
                .padding(.top, Spacing.sm)

            if filteredIntents.isEmpty {
                Text("stats_empty")
                    .font(.body)
                    .foregroundStyle(Color.textTertiary)
            } else {
                ForEach(filteredIntents.sorted(by: { ($0.decidedAt ?? .distantPast) > ($1.decidedAt ?? .distantPast) })) { intent in
                    historyRow(intent)
                }
            }
        }
    }

    private func historyRow(_ intent: PurchaseIntent) -> some View {
        Button {
            if intent.resolvedDecision == .skipped || intent.resolvedDecision == .expired {
                intentToConvert = intent
            }
        } label: {
            HStack {
                if let category = intent.resolvedCategory {
                    Image(systemName: category.symbolName)
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundStyle(Color.accent)
                        .frame(width: 24)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(intent.itemName)
                        .font(.body)
                        .foregroundStyle(Color.textPrimary)
                        .lineLimit(1)

                    if let decidedAt = intent.decidedAt {
                        Text(decidedAt.formatted(date: .abbreviated, time: .shortened))
                            .font(.caption)
                            .foregroundStyle(Color.textTertiary)
                    }
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 2) {
                    Text(intent.amount.formattedCurrency(code: intent.currencyCode))
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundStyle(Color.textPrimary)

                    Text(decisionLabel(intent))
                        .font(.caption)
                        .foregroundStyle(decisionColor(intent))
                }
            }
            .padding(.vertical, Spacing.xs)
        }
        .buttonStyle(.plain)
        .contextMenu {
            if intent.resolvedDecision == .skipped || intent.resolvedDecision == .expired {
                Button {
                    intentToConvert = intent
                } label: {
                    Label(String(localized: "stats_convert_confirm"), systemImage: "cart")
                }
            }
            Button(role: .destructive) {
                modelContext.delete(intent)
            } label: {
                Label(String(localized: "action_delete"), systemImage: "trash")
            }
        }
    }

    private func decisionLabel(_ intent: PurchaseIntent) -> LocalizedStringKey {
        switch intent.resolvedDecision {
        case .skipped, .expired: "stats_skipped_label"
        case .bought: "stats_bought_label"
        case nil: ""
        }
    }

    private func decisionColor(_ intent: PurchaseIntent) -> Color {
        switch intent.resolvedDecision {
        case .skipped, .expired: .success
        case .bought: .textTertiary
        case nil: .textTertiary
        }
    }
}
