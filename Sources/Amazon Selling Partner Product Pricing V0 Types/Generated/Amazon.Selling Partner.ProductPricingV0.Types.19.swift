import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingOffersRequestParams: Hashable, Sendable, JSON.Coded {
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("ItemCondition")
        public var itemCondition: Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequestParams.ItemCondition
        @Named("SellerSKU")
        public var sellerSku: String
        @Named("CustomerType")
        public var customerType: Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequestParams.CustomerType?

        public init(
            marketplaceId: String,
            itemCondition: Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequestParams.ItemCondition,
            sellerSku: String,
            customerType: Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequestParams.CustomerType? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.itemCondition = itemCondition
            self.sellerSku = sellerSku
            self.customerType = customerType
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequestParams.ItemCondition {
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

extension Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequestParams.CustomerType {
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

extension Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequestParams {
    public enum ItemCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case used
        case collectible
        case refurbished
        case club
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequestParams {
    public enum CustomerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consumer
        case business
        case other(String)
    }
}
