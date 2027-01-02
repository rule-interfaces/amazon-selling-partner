public import JSON

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum DateGranularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case month
        case week
        case other(String)
    }
}

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.DateGranularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAY": .day
            case "MONTH": .month
            case "WEEK": .week
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "DAY"
        case .month: "MONTH"
        case .week: "WEEK"
        case .other(let value): value
        }
    }
}
