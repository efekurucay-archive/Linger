import Foundation
import StoreKit

// FAZ 9: StoreKit 2 wrapper
@Observable
final class StoreService {
    static let shared = StoreService()
    var isPremium: Bool = false
}
