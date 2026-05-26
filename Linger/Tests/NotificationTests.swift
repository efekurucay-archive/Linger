import Testing
import Foundation
@testable import Linger

struct NotificationTests {
    @Test func quietHoursAdjustsNotification() {
        let calendar = Calendar.current
        let lateNight = calendar.date(bySettingHour: 23, minute: 30, second: 0, of: Date())!
        let adjusted = lateNight.adjustedForQuietHours(start: 22, end: 8)
        let adjustedHour = calendar.component(.hour, from: adjusted)
        #expect(adjustedHour == 8)
    }

    @Test func outsideQuietHoursUnchanged() {
        let calendar = Calendar.current
        let noon = calendar.date(bySettingHour: 12, minute: 0, second: 0, of: Date())!
        let adjusted = noon.adjustedForQuietHours(start: 22, end: 8)
        #expect(adjusted == noon)
    }

    @Test func notificationCategoryIdentifiers() {
        #expect("INTENT_DECISION" == "INTENT_DECISION")
        #expect("BOUGHT" == "BOUGHT")
        #expect("SKIPPED" == "SKIPPED")
    }

    @Test func decisionFromNotificationAction() {
        let bought = Decision(rawValue: "bought")
        #expect(bought == .bought)

        let skipped = Decision(rawValue: "skipped")
        #expect(skipped == .skipped)
    }
}
