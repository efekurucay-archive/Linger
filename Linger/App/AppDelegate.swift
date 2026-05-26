import UIKit
import UserNotifications
import SwiftData

class AppDelegate: NSObject, UIApplicationDelegate, UNUserNotificationCenterDelegate {
    var modelContainer: ModelContainer?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        UNUserNotificationCenter.current().delegate = self
        NotificationService.registerCategories()
        return true
    }

    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        let userInfo = response.notification.request.content.userInfo

        guard let intentIDString = userInfo["intentID"] as? String,
              let intentID = UUID(uuidString: intentIDString) else {
            completionHandler()
            return
        }

        switch response.actionIdentifier {
        case "BOUGHT":
            handleDecision(.bought, for: intentID)
        case "SKIPPED":
            handleDecision(.skipped, for: intentID)
            HapticsService.success()
        case UNNotificationDefaultActionIdentifier:
            NavigationCoordinator.shared.pendingIntentID = intentID
        default:
            break
        }

        completionHandler()
    }

    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        completionHandler([.banner, .sound])
    }

    private func handleDecision(_ decision: Decision, for intentID: UUID) {
        guard let container = modelContainer else { return }
        let context = ModelContext(container)

        let predicate = #Predicate<PurchaseIntent> { $0.id == intentID }
        var descriptor = FetchDescriptor(predicate: predicate)
        descriptor.fetchLimit = 1

        guard let intent = try? context.fetch(descriptor).first else { return }
        intent.markDecision(decision)
        try? context.save()
    }
}
