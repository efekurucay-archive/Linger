import Foundation

extension Double {
    func formattedCurrency(code: String) -> String {
        self.formatted(.currency(code: code))
    }

    static var defaultCurrencyCode: String {
        Locale.current.currency?.identifier ?? "USD"
    }
}
