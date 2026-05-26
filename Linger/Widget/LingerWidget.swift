import WidgetKit
import SwiftUI
import SwiftData

struct LingerWidget: Widget {
    let kind: String = "LingerWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: LingerTimelineProvider()) { entry in
            LingerWidgetEntryView(entry: entry)
                .containerBackground(Color("BackgroundPrimary"), for: .widget)
        }
        .configurationDisplayName("Linger")
        .description("widget_description")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// MARK: - Entry

struct LingerWidgetEntry: TimelineEntry {
    let date: Date
    let savedThisMonth: Double
    let currencyCode: String
    let pendingItems: [(name: String, timeText: String)]
}

// MARK: - Provider

struct LingerTimelineProvider: TimelineProvider {
    func placeholder(in context: Context) -> LingerWidgetEntry {
        LingerWidgetEntry(
            date: Date(),
            savedThisMonth: 4300,
            currencyCode: "TRY",
            pendingItems: [
                (name: "Spor ayakkabı", timeText: "2 saat sonra"),
                (name: "Mekanik klavye", timeText: "yarın 14:30")
            ]
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (LingerWidgetEntry) -> Void) {
        completion(makeEntry())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<LingerWidgetEntry>) -> Void) {
        let entry = makeEntry()
        let nextUpdate = Date().addingTimeInterval(1800)
        completion(Timeline(entries: [entry], policy: .after(nextUpdate)))
    }

    private func makeEntry() -> LingerWidgetEntry {
        guard let container = try? ICloudService.makeWidgetContainer() else {
            return LingerWidgetEntry(date: Date(), savedThisMonth: 0, currencyCode: "USD", pendingItems: [])
        }

        let context = ModelContext(container)
        let startOfMonth = Date.startOfCurrentMonth()

        let allDescriptor = FetchDescriptor<PurchaseIntent>()
        let allIntents = (try? context.fetch(allDescriptor)) ?? []

        let saved = allIntents
            .filter { $0.decidedAt ?? .distantPast >= startOfMonth }
            .reduce(0.0) { $0 + $1.savedAmount }

        let currencyCode = allIntents.first?.currencyCode ?? Double.defaultCurrencyCode

        let pendingDescriptor = FetchDescriptor<PurchaseIntent>(
            predicate: #Predicate { $0.decision == nil },
            sortBy: [SortDescriptor(\PurchaseIntent.decisionDate)]
        )
        let pending = (try? context.fetch(pendingDescriptor)) ?? []

        let items = pending.prefix(2).map { intent in
            (name: intent.itemName, timeText: intent.decisionDate.timeRemainingText)
        }

        return LingerWidgetEntry(
            date: Date(),
            savedThisMonth: saved,
            currencyCode: currencyCode,
            pendingItems: Array(items)
        )
    }
}

// MARK: - Views

struct LingerWidgetEntryView: View {
    let entry: LingerWidgetEntry

    @Environment(\.widgetFamily) var family

    var body: some View {
        switch family {
        case .systemSmall:
            smallWidget
        case .systemMedium:
            mediumWidget
        default:
            smallWidget
        }
    }

    private var smallWidget: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("widget_saved_label")
                .font(.caption)
                .foregroundStyle(Color("TextSecondary"))

            Spacer()

            Text(entry.savedThisMonth.formattedCurrency(code: entry.currencyCode))
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(Color("Accent"))
                .minimumScaleFactor(0.6)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .widgetURL(URL(string: "linger://home"))
    }

    private var mediumWidget: some View {
        HStack(spacing: Spacing.md) {
            VStack(alignment: .leading, spacing: Spacing.sm) {
                Text("widget_saved_label")
                    .font(.caption)
                    .foregroundStyle(Color("TextSecondary"))

                Spacer()

                Text(entry.savedThisMonth.formattedCurrency(code: entry.currencyCode))
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(Color("Accent"))
                    .minimumScaleFactor(0.6)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            if !entry.pendingItems.isEmpty {
                Rectangle()
                    .fill(Color("Divider"))
                    .frame(width: 0.5)

                VStack(alignment: .leading, spacing: Spacing.sm) {
                    ForEach(Array(entry.pendingItems.enumerated()), id: \.offset) { _, item in
                        VStack(alignment: .leading, spacing: 2) {
                            Text(item.name)
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundStyle(Color("TextPrimary"))
                                .lineLimit(1)

                            Text(item.timeText)
                                .font(.caption2)
                                .foregroundStyle(Color("TextSecondary"))
                        }
                    }
                    Spacer()
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .widgetURL(URL(string: "linger://home"))
    }
}
