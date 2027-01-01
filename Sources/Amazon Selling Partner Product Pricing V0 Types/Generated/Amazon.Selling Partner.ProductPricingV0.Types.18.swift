import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemOffersRequestParams: Hashable, Sendable, JSON.Coded {
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("ItemCondition")
        public var itemCondition: Amazon.`Selling Partner`.ProductPricingV0.ItemOffersRequestParams.ItemCondition
        @Named("CustomerType")
        public var customerType: Amazon.`Selling Partner`.ProductPricingV0.ItemOffersRequestParams.CustomerType?
        @Named("Asin")
        public var asin: String?

        public init(
            marketplaceId: String,
            itemCondition: Amazon.`Selling Partner`.ProductPricingV0.ItemOffersRequestParams.ItemCondition,
            customerType: Amazon.`Selling Partner`.ProductPricingV0.ItemOffersRequestParams.CustomerType? = nil,
            asin: String? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.itemCondition = itemCondition
            self.customerType = customerType
            self.asin = asin
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.ItemOffersRequestParams.ItemCondition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "New": .new
            case "Used": .used
            case "Collectible": .collectible
            case "Refurbished": .refurbished
            case "Club": .club
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "New"
        case .used: "Used"
        case .collectible: "Collectible"
        case .refurbished: "Refurbished"
        case .club: "Club"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.ItemOffersRequestParams.CustomerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Consumer": .consumer
            case "Business": .business
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .consumer: "Consumer"
        case .business: "Business"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.ItemOffersRequestParams {
    public enum ItemCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case used
        case collectible
        case refurbished
        case club
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.ItemOffersRequestParams {
    public enum CustomerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consumer
        case business
        case other(String)
    }
}
