import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOffersResult: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("ItemCondition")
        public var itemCondition: Amazon.`Selling Partner`.ProductPricingV0.GetOffersResult.ItemCondition
        public var status: String
        @Named("Identifier")
        public var identifier: Amazon.`Selling Partner`.ProductPricingV0.ItemIdentifier
        @Named("Summary")
        public var summary: Amazon.`Selling Partner`.ProductPricingV0.Summary
        @Named("Offers")
        public var offers: [Amazon.`Selling Partner`.ProductPricingV0.OfferDetail]
        @Named("ASIN")
        public var asin: String?
        @Named("SKU")
        public var sku: String?

        public init(
            marketplaceId: String,
            itemCondition: Amazon.`Selling Partner`.ProductPricingV0.GetOffersResult.ItemCondition,
            status: String,
            identifier: Amazon.`Selling Partner`.ProductPricingV0.ItemIdentifier,
            summary: Amazon.`Selling Partner`.ProductPricingV0.Summary,
            offers: [Amazon.`Selling Partner`.ProductPricingV0.OfferDetail],
            asin: String? = nil,
            sku: String? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.itemCondition = itemCondition
            self.status = status
            self.identifier = identifier
            self.summary = summary
            self.offers = offers
            self.asin = asin
            self.sku = sku
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.GetOffersResult.ItemCondition {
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

extension Amazon.`Selling Partner`.ProductPricingV0.GetOffersResult {
    public enum ItemCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case used
        case collectible
        case refurbished
        case club
        case other(String)
    }
}
