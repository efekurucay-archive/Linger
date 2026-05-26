import SwiftUI
import SwiftData

@main
struct LingerApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    let modelContainer: ModelContainer

    init() {
        let isPremium = StoreService.shared.isPremium
        let syncEnabled = isPremium && ICloudService.isSyncEnabled

        do {
            modelContainer = try ICloudService.makeModelContainer(syncEnabled: syncEnabled)
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
        appDelegate.modelContainer = modelContainer
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(modelContainer)
    }
}

struct ContentView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @AppStorage("appTheme") private var appTheme: String = AppTheme.system.rawValue

    private var colorScheme: ColorScheme? {
        AppTheme(rawValue: appTheme)?.colorScheme
    }

    var body: some View {
        Group {
            if hasCompletedOnboarding {
                HomeView()
            } else {
                OnboardingView()
            }
        }
        .preferredColorScheme(colorScheme)
        .task {
            await StoreService.shared.checkEntitlements()
        }
    }
}
