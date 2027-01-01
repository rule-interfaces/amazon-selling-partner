public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOfferMetricsRequestSort: Hashable, Sendable, JSON.Coded {
        public var order: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestSort.Order
        public var key: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestSort.Key

        public init(order: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestSort.Order, key: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestSort.Key) {
            self.order = order
            self.key = key
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestSort.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASC": .asc
            case "DESC": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "ASC"
        case .desc: "DESC"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestSort.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHIPPED_SUBSCRIPTION_UNITS": .shippedSubscriptionUnits
            case "TOTAL_SUBSCRIPTIONS_REVENUE": .totalSubscriptionsRevenue
            case "ACTIVE_SUBSCRIPTIONS": .activeSubscriptions
            case "NEXT_90DAYS_SHIPPED_SUBSCRIPTION_UNITS": .next90DaysShippedSubscriptionUnits
            case "NEXT_60DAYS_SHIPPED_SUBSCRIPTION_UNITS": .next60DaysShippedSubscriptionUnits
            case "NEXT_30DAYS_SHIPPED_SUBSCRIPTION_UNITS": .next30DaysShippedSubscriptionUnits
            case "NEXT_90DAYS_TOTAL_SUBSCRIPTIONS_REVENUE": .next90DaysTotalSubscriptionsRevenue
            case "NEXT_60DAYS_TOTAL_SUBSCRIPTIONS_REVENUE": .next60DaysTotalSubscriptionsRevenue
            case "NEXT_30DAYS_TOTAL_SUBSCRIPTIONS_REVENUE": .next30DaysTotalSubscriptionsRevenue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shippedSubscriptionUnits: "SHIPPED_SUBSCRIPTION_UNITS"
        case .totalSubscriptionsRevenue: "TOTAL_SUBSCRIPTIONS_REVENUE"
        case .activeSubscriptions: "ACTIVE_SUBSCRIPTIONS"
        case .next90DaysShippedSubscriptionUnits: "NEXT_90DAYS_SHIPPED_SUBSCRIPTION_UNITS"
        case .next60DaysShippedSubscriptionUnits: "NEXT_60DAYS_SHIPPED_SUBSCRIPTION_UNITS"
        case .next30DaysShippedSubscriptionUnits: "NEXT_30DAYS_SHIPPED_SUBSCRIPTION_UNITS"
        case .next90DaysTotalSubscriptionsRevenue: "NEXT_90DAYS_TOTAL_SUBSCRIPTIONS_REVENUE"
        case .next60DaysTotalSubscriptionsRevenue: "NEXT_60DAYS_TOTAL_SUBSCRIPTIONS_REVENUE"
        case .next30DaysTotalSubscriptionsRevenue: "NEXT_30DAYS_TOTAL_SUBSCRIPTIONS_REVENUE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestSort {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shippedSubscriptionUnits
        case totalSubscriptionsRevenue
        case activeSubscriptions
        case next90DaysShippedSubscriptionUnits
        case next60DaysShippedSubscriptionUnits
        case next30DaysShippedSubscriptionUnits
        case next90DaysTotalSubscriptionsRevenue
        case next60DaysTotalSubscriptionsRevenue
        case next30DaysTotalSubscriptionsRevenue
        case other(String)
    }
}
