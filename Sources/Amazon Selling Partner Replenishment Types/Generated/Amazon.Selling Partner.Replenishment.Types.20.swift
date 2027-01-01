import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveriesCondition: Hashable, Sendable, JSON.Coded {
        public var condition: Amazon.`Selling Partner`.Replenishment.DeliveriesCondition.Condition?
        @Named("next30DaysDeliveries")
        public var next30DaysDeliveries: Int64?

        public init(condition: Amazon.`Selling Partner`.Replenishment.DeliveriesCondition.Condition? = nil, next30DaysDeliveries: Int64? = nil) {
            self.condition = condition
            self.next30DaysDeliveries = next30DaysDeliveries
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.DeliveriesCondition.Condition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NEXT_30_DAYS_DELIVERIES_PAUSED_PRICING": .next30DaysDeliveriesPausedPricing
            case "NEXT_30_DAYS_DELIVERIES_PAUSED_NON_BUYABLE": .next30DaysDeliveriesPausedNonBuyable
            case "NEXT_30_DAYS_DELIVERIES_AT_LOW_INVENTORY_RISK_ONLY": .next30DaysDeliveriesAtLowInventoryRiskOnly
            case "NEXT_30_DAYS_DELIVERIES_AT_LOW_INVENTORY_RISK": .next30DaysDeliveriesAtLowInventoryRisk
            case "NO_ISSUES_FOR_NEXT_30_DAYS_DELIVERIES": .noIssuesForNext30DaysDeliveries
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .next30DaysDeliveriesPausedPricing: "NEXT_30_DAYS_DELIVERIES_PAUSED_PRICING"
        case .next30DaysDeliveriesPausedNonBuyable: "NEXT_30_DAYS_DELIVERIES_PAUSED_NON_BUYABLE"
        case .next30DaysDeliveriesAtLowInventoryRiskOnly: "NEXT_30_DAYS_DELIVERIES_AT_LOW_INVENTORY_RISK_ONLY"
        case .next30DaysDeliveriesAtLowInventoryRisk: "NEXT_30_DAYS_DELIVERIES_AT_LOW_INVENTORY_RISK"
        case .noIssuesForNext30DaysDeliveries: "NO_ISSUES_FOR_NEXT_30_DAYS_DELIVERIES"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.DeliveriesCondition {
    public enum Condition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case next30DaysDeliveriesPausedPricing
        case next30DaysDeliveriesPausedNonBuyable
        case next30DaysDeliveriesAtLowInventoryRiskOnly
        case next30DaysDeliveriesAtLowInventoryRisk
        case noIssuesForNext30DaysDeliveries
        case other(String)
    }
}
