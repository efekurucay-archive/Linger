import SwiftUI

@Observable
final class NavigationCoordinator {
    static let shared = NavigationCoordinator()
    var pendingIntentID: UUID?
}
