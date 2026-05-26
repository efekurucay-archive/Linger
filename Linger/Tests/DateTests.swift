import Testing
import Foundation
@testable import Linger

struct DateTests {
    @Test func isPast() {
        let past = Date().addingTimeInterval(-3600)
        #expect(past.isPast)

        let future = Date().addingTimeInterval(3600)
        #expect(!future.isPast)
    }

    @Test func quietHoursWrapping() {
        let calendar = Calendar.current
        let midnight = calendar.date(bySettingHour: 23, minute: 30, second: 0, of: Date())!

        #expect(midnight.isWithinQuietHours(start: 22, end: 8))

        let earlyMorning = calendar.date(bySettingHour: 5, minute: 0, second: 0, of: Date())!
        #expect(earlyMorning.isWithinQuietHours(start: 22, end: 8))

        let noon = calendar.date(bySettingHour: 12, minute: 0, second: 0, of: Date())!
        #expect(!noon.isWithinQuietHours(start: 22, end: 8))
    }

    @Test func quietHoursAdjustment() {
        let calendar = Calendar.current
        let midnight = calendar.date(bySettingHour: 23, minute: 30, second: 0, of: Date())!
        let adjusted = midnight.adjustedForQuietHours(start: 22, end: 8)
        let adjustedHour = calendar.component(.hour, from: adjusted)
        #expect(adjustedHour == 8)
    }

    @Test func startOfCurrentMonth() {
        let start = Date.startOfCurrentMonth()
        let components = Calendar.current.dateComponents([.day], from: start)
        #expect(components.day == 1)
    }

    @Test func startOfCurrentYear() {
        let start = Date.startOfCurrentYear()
        let components = Calendar.current.dateComponents([.month, .day], from: start)
        #expect(components.month == 1)
        #expect(components.day == 1)
    }
}
