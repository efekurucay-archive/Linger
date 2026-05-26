import AppIntents
import SwiftUI

struct AddIntentShortcut: AppIntent {
    static var title: LocalizedStringResource = "Add purchase intent"
    static var description: IntentDescription = "Add something you want to buy to Linger"
    static var openAppWhenRun: Bool = true

    @Parameter(title: "Item name")
    var itemName: String

    @Parameter(title: "Amount")
    var amount: Double

    func perform() async throws -> some IntentResult {
        NavigationCoordinator.shared.pendingIntentID = nil
        return .result()
    }

    static var parameterSummary: some ParameterSummary {
        Summary("Add \(\.$itemName) for \(\.$amount)")
    }
}

struct OpenLingerShortcut: AppIntent {
    static var title: LocalizedStringResource = "Open Linger"
    static var description: IntentDescription = "Open Linger to add or review items"
    static var openAppWhenRun: Bool = true

    func perform() async throws -> some IntentResult {
        return .result()
    }
}

struct LingerShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: OpenLingerShortcut(),
            phrases: [
                "Open \(.applicationName)",
                "I want to think about a purchase in \(.applicationName)",
                "\(.applicationName)'da bir şey ertelemek istiyorum"
            ],
            shortTitle: "Open Linger",
            systemImageName: "hourglass"
        )
    }
}
