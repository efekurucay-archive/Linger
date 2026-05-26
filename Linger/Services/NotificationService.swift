import Foundation
import UserNotifications

struct NotificationService {
    static func requestPermission() async -> Bool {
        let center = UNUserNotificationCenter.current()
        do {
            return try await center.requestAuthorization(options: [.alert, .sound, .badge])
        } catch {
            return false
        }
    }

    static func scheduleReminder(for intent: PurchaseIntent) {
        var fireDate = intent.decisionDate

        let quietEnabled = UserDefaults.standard.bool(forKey: "quietHoursEnabled")
        if quietEnabled {
            let start = UserDefaults.standard.integer(forKey: "quietHoursStart")
            let end = UserDefaults.standard.integer(forKey: "quietHoursEnd")
            fireDate = fireDate.adjustedForQuietHours(start: start, end: end)
        }

        let content = UNMutableNotificationContent()
        content.title = String(localized: "notification_title")
        content.body = "\(intent.itemName) — \(intent.amount.formattedCurrency(code: intent.currencyCode))"
        content.sound = .default
        content.userInfo = ["intentID": intent.id.uuidString]
        content.categoryIdentifier = "INTENT_DECISION"

        let trigger = UNCalendarNotificationTrigger(
            dateMatching: Calendar.current.dateComponents(
                [.year, .month, .day, .hour, .minute],
                from: fireDate
            ),
            repeats: false
        )

        let request = UNNotificationRequest(
            identifier: intent.id.uuidString,
            content: content,
            trigger: trigger
        )
        UNUserNotificationCenter.current().add(request)
    }

    static func cancelReminder(for intentID: UUID) {
        UNUserNotificationCenter.current()
            .removePendingNotificationRequests(withIdentifiers: [intentID.uuidString])
    }

    static func registerCategories() {
        let boughtAction = UNNotificationAction(
            identifier: "BOUGHT",
            title: String(localized: "action_bought"),
            options: []
        )
        let skippedAction = UNNotificationAction(
            identifier: "SKIPPED",
            title: String(localized: "action_skipped"),
            options: []
        )
        let category = UNNotificationCategory(
            identifier: "INTENT_DECISION",
            actions: [boughtAction, skippedAction],
            intentIdentifiers: [],
            options: []
        )
        UNUserNotificationCenter.current().setNotificationCategories([category])
    }

    static func permissionStatus() async -> UNAuthorizationStatus {
        await UNUserNotificationCenter.current().notificationSettings().authorizationStatus
    }
}
