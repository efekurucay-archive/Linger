import ActivityKit
import SwiftUI
import WidgetKit

struct LingerLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: LingerActivityAttributes.self) { context in
            lockScreenView(context: context)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Image(systemName: "hourglass")
                        .font(.title2)
                        .foregroundStyle(Color("Accent"))
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text(timerEndDate(from: context.state.remainingSeconds), style: .timer)
                        .font(.title2)
                        .fontWeight(.medium)
                        .monospacedDigit()
                        .foregroundStyle(Color("TextPrimary"))
                }
                DynamicIslandExpandedRegion(.bottom) {
                    HStack {
                        Text(context.state.itemName)
                            .font(.subheadline)
                            .foregroundStyle(Color("TextPrimary"))
                        Spacer()
                        Text(context.state.amount.formatted(.currency(code: context.state.currencyCode)))
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundStyle(Color("Accent"))
                    }
                    .padding(.horizontal, 4)
                }
            } compactLeading: {
                Image(systemName: "hourglass")
                    .foregroundStyle(Color("Accent"))
            } compactTrailing: {
                Text(timerEndDate(from: context.state.remainingSeconds), style: .timer)
                    .monospacedDigit()
                    .foregroundStyle(Color("TextPrimary"))
                    .frame(minWidth: 36)
            } minimal: {
                Image(systemName: "hourglass")
                    .foregroundStyle(Color("Accent"))
            }
        }
    }

    private func lockScreenView(context: ActivityViewContext<LingerActivityAttributes>) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(context.state.itemName)
                    .font(.headline)
                    .foregroundStyle(Color("TextPrimary"))
                Text(context.state.amount.formatted(.currency(code: context.state.currencyCode)))
                    .font(.subheadline)
                    .foregroundStyle(Color("Accent"))
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 4) {
                Image(systemName: "hourglass")
                    .font(.title3)
                    .foregroundStyle(Color("Accent"))
                Text(timerEndDate(from: context.state.remainingSeconds), style: .timer)
                    .font(.subheadline)
                    .monospacedDigit()
                    .foregroundStyle(Color("TextSecondary"))
            }
        }
        .padding(16)
        .background(Color("BackgroundSecondary"))
    }

    private func timerEndDate(from remainingSeconds: Int) -> Date {
        Date().addingTimeInterval(TimeInterval(remainingSeconds))
    }
}
