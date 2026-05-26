import WidgetKit
import SwiftUI

// FAZ 11: widget implementation
struct LingerWidget: Widget {
    let kind: String = "LingerWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: LingerTimelineProvider()) { entry in
            Text("Linger")
        }
        .configurationDisplayName("Linger")
        .description("Biriktirdiğin tutarı gör")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

struct LingerTimelineProvider: TimelineProvider {
    func placeholder(in context: Context) -> LingerWidgetEntry {
        LingerWidgetEntry(date: Date())
    }

    func getSnapshot(in context: Context, completion: @escaping (LingerWidgetEntry) -> Void) {
        completion(LingerWidgetEntry(date: Date()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<LingerWidgetEntry>) -> Void) {
        let entry = LingerWidgetEntry(date: Date())
        let timeline = Timeline(entries: [entry], policy: .after(Date().addingTimeInterval(1800)))
        completion(timeline)
    }
}

struct LingerWidgetEntry: TimelineEntry {
    let date: Date
}
