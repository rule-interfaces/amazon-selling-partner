public import JSON

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum DateGranularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case other(String)
    }
}

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.DateGranularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAY": .day
            case "WEEK": .week
            case "MONTH": .month
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "DAY"
        case .week: "WEEK"
        case .month: "MONTH"
        case .other(let value): value
        }
    }
}
