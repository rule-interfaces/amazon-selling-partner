import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("ItemCondition")
        public var itemCondition: Amazon.`Selling Partner`.ProductPricingV0.ItemIdentifier.ItemCondition
        @Named("ASIN")
        public var asin: String?
        @Named("SellerSKU")
        public var sellerSku: String?

        public init(marketplaceId: String, itemCondition: Amazon.`Selling Partner`.ProductPricingV0.ItemIdentifier.ItemCondition, asin: String? = nil, sellerSku: String? = nil) {
            self.marketplaceId = marketplaceId
            self.itemCondition = itemCondition
            self.asin = asin
            self.sellerSku = sellerSku
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.ItemIdentifier.ItemCondition {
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

extension Amazon.`Selling Partner`.ProductPricingV0.ItemIdentifier {
    public enum ItemCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case used
        case collectible
        case refurbished
        case club
        case other(String)
    }
}
