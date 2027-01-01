public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOffersRequestSort: Hashable, Sendable, JSON.Coded {
        public var order: Amazon.`Selling Partner`.Replenishment.ListOffersRequestSort.Order
        public var key: Amazon.`Selling Partner`.Replenishment.ListOffersRequestSort.Key

        public init(order: Amazon.`Selling Partner`.Replenishment.ListOffersRequestSort.Order, key: Amazon.`Selling Partner`.Replenishment.ListOffersRequestSort.Key) {
            self.order = order
            self.key = key
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOffersRequestSort.Order {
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

extension Amazon.`Selling Partner`.Replenishment.ListOffersRequestSort.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASIN": .asin
            case "SELLING_PARTNER_FUNDED_BASE_DISCOUNT_PERCENTAGE": .sellingPartnerFundedBaseDiscountPercentage
            case "SELLING_PARTNER_FUNDED_TIERED_DISCOUNT_PERCENTAGE": .sellingPartnerFundedTieredDiscountPercentage
            case "AMAZON_FUNDED_BASE_DISCOUNT_PERCENTAGE": .amazonFundedBaseDiscountPercentage
            case "AMAZON_FUNDED_TIERED_DISCOUNT_PERCENTAGE": .amazonFundedTieredDiscountPercentage
            case "INVENTORY": .inventory
            case "PRICE": .price
            case "SUBSCRIPTION_COUNT": .subscriptionCount
            case "FULFILLMENT_NETWORK_ID_TYPE": .fulfillmentNetworkIdType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asin: "ASIN"
        case .sellingPartnerFundedBaseDiscountPercentage: "SELLING_PARTNER_FUNDED_BASE_DISCOUNT_PERCENTAGE"
        case .sellingPartnerFundedTieredDiscountPercentage: "SELLING_PARTNER_FUNDED_TIERED_DISCOUNT_PERCENTAGE"
        case .amazonFundedBaseDiscountPercentage: "AMAZON_FUNDED_BASE_DISCOUNT_PERCENTAGE"
        case .amazonFundedTieredDiscountPercentage: "AMAZON_FUNDED_TIERED_DISCOUNT_PERCENTAGE"
        case .inventory: "INVENTORY"
        case .price: "PRICE"
        case .subscriptionCount: "SUBSCRIPTION_COUNT"
        case .fulfillmentNetworkIdType: "FULFILLMENT_NETWORK_ID_TYPE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOffersRequestSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOffersRequestSort {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asin
        case sellingPartnerFundedBaseDiscountPercentage
        case sellingPartnerFundedTieredDiscountPercentage
        case amazonFundedBaseDiscountPercentage
        case amazonFundedTieredDiscountPercentage
        case inventory
        case price
        case subscriptionCount
        case fulfillmentNetworkIdType
        case other(String)
    }
}
