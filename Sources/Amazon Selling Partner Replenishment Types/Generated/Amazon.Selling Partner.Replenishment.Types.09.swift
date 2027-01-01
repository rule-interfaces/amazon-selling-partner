import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOffersRequestFilters: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("programTypes")
        public var programTypes: [String]
        public var skus: [String]?
        public var asins: [String]?
        public var eligibilities: [Amazon.`Selling Partner`.Replenishment.ListOffersRequestFilters.Eligibilities]?
        public var preferences: Amazon.`Selling Partner`.Replenishment.Preference?
        public var promotions: Amazon.`Selling Partner`.Replenishment.Promotion?
        @Named("deliveriesConditions")
        public var deliveriesConditions: [Amazon.`Selling Partner`.Replenishment.ListOffersRequestFilters.DeliveriesConditions]?

        public init(
            marketplaceId: String,
            programTypes: [String],
            skus: [String]? = nil,
            asins: [String]? = nil,
            eligibilities: [Amazon.`Selling Partner`.Replenishment.ListOffersRequestFilters.Eligibilities]? = nil,
            preferences: Amazon.`Selling Partner`.Replenishment.Preference? = nil,
            promotions: Amazon.`Selling Partner`.Replenishment.Promotion? = nil,
            deliveriesConditions: [Amazon.`Selling Partner`.Replenishment.ListOffersRequestFilters.DeliveriesConditions]? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.programTypes = programTypes
            self.skus = skus
            self.asins = asins
            self.eligibilities = eligibilities
            self.preferences = preferences
            self.promotions = promotions
            self.deliveriesConditions = deliveriesConditions
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOffersRequestFilters.Eligibilities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ELIGIBLE": .eligible
            case "INELIGIBLE": .ineligible
            case "SUSPENDED": .suspended
            case "REPLENISHMENT_ONLY_ORDERING": .replenishmentOnlyOrdering
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eligible: "ELIGIBLE"
        case .ineligible: "INELIGIBLE"
        case .suspended: "SUSPENDED"
        case .replenishmentOnlyOrdering: "REPLENISHMENT_ONLY_ORDERING"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOffersRequestFilters.DeliveriesConditions {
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

extension Amazon.`Selling Partner`.Replenishment.ListOffersRequestFilters {
    public enum Eligibilities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eligible
        case ineligible
        case suspended
        case replenishmentOnlyOrdering
        case other(String)
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOffersRequestFilters {
    public enum DeliveriesConditions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case next30DaysDeliveriesPausedPricing
        case next30DaysDeliveriesPausedNonBuyable
        case next30DaysDeliveriesAtLowInventoryRiskOnly
        case next30DaysDeliveriesAtLowInventoryRisk
        case noIssuesForNext30DaysDeliveries
        case other(String)
    }
}
