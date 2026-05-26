import ActivityKit
import Foundation

struct LiveActivityService {
    static func startActivity(for intent: PurchaseIntent) {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }

        let remainingSeconds = Int(intent.decisionDate.timeIntervalSinceNow)
        guard remainingSeconds > 0 else { return }

        let attributes = LingerActivityAttributes(intentID: intent.id.uuidString)
        let state = LingerActivityAttributes.ContentState(
            remainingSeconds: remainingSeconds,
            itemName: intent.itemName,
            amount: intent.amount,
            currencyCode: intent.currencyCode
        )

        do {
            _ = try Activity.request(
                attributes: attributes,
                content: .init(state: state, staleDate: intent.decisionDate),
                pushType: nil
            )
        } catch {
            // activity not started
        }
    }

    static func endActivity(for intentID: UUID) {
        let idString = intentID.uuidString
        for activity in Activity<LingerActivityAttributes>.activities {
            if activity.attributes.intentID == idString {
                Task {
                    await activity.end(nil, dismissalPolicy: .immediate)
                }
            }
        }
    }

    static func endAllActivities() {
        for activity in Activity<LingerActivityAttributes>.activities {
            Task {
                await activity.end(nil, dismissalPolicy: .immediate)
            }
        }
    }
}
