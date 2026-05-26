import Foundation

extension Date {
    var isPast: Bool {
        self < Date()
    }

    var timeRemainingText: String {
        let now = Date()
        guard self > now else {
            return String(localized: "home_time_ready")
        }

        let interval = self.timeIntervalSince(now)
        let hours = Int(interval / 3600)
        let minutes = Int((interval.truncatingRemainder(dividingBy: 3600)) / 60)

        if hours >= 24 {
            let formatter = DateFormatter()
            formatter.dateStyle = .none
            formatter.timeStyle = .short
            let timeString = formatter.string(from: self)

            if Calendar.current.isDateInTomorrow(self) {
                return String(localized: "home_time_tomorrow_at \(timeString)")
            }
            return self.formatted(date: .abbreviated, time: .shortened)
        }

        if hours > 0 {
            return String(localized: "home_time_hours_remaining \(hours)")
        }

        return String(localized: "home_time_minutes_remaining \(minutes)")
    }

    var relativeCreationText: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .none
        formatter.timeStyle = .short
        let timeString = formatter.string(from: self)

        if Calendar.current.isDateInYesterday(self) {
            return String(localized: "decision_added_yesterday \(timeString)")
        }

        if Calendar.current.isDateInToday(self) {
            return String(localized: "decision_added_today \(timeString)")
        }

        return self.formatted(date: .abbreviated, time: .shortened)
    }

    func isWithinQuietHours(start: Int, end: Int) -> Bool {
        let hour = Calendar.current.component(.hour, from: self)
        if start <= end {
            return hour >= start && hour < end
        }
        return hour >= start || hour < end
    }

    func adjustedForQuietHours(start: Int, end: Int) -> Date {
        guard isWithinQuietHours(start: start, end: end) else { return self }

        var adjusted = Calendar.current.startOfDay(for: self)
        adjusted = Calendar.current.date(bySettingHour: end, minute: 0, second: 0, of: adjusted) ?? self

        if Calendar.current.component(.hour, from: self) >= start && start > end {
            adjusted = Calendar.current.date(byAdding: .day, value: 1, to: adjusted) ?? adjusted
        }

        return adjusted
    }

    static func startOfCurrentMonth() -> Date {
        Calendar.current.date(from: Calendar.current.dateComponents([.year, .month], from: Date())) ?? Date()
    }

    static func startOfCurrentWeek() -> Date {
        Calendar.current.date(from: Calendar.current.dateComponents([.yearForWeekOfYear, .weekOfYear], from: Date())) ?? Date()
    }

    static func startOfCurrentYear() -> Date {
        Calendar.current.date(from: Calendar.current.dateComponents([.year], from: Date())) ?? Date()
    }
}
