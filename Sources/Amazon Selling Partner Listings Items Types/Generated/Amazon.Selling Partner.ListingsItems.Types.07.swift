import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemOfferByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("offerType")
        public var offerType: Amazon.`Selling Partner`.ListingsItems.ItemOfferByMarketplace.OfferType
        public var price: Amazon.`Selling Partner`.ListingsItems.Money
        public var points: Amazon.`Selling Partner`.ListingsItems.Points?
        public var audience: Amazon.`Selling Partner`.ListingsItems.Audience?
        @Named("replenishmentDiscount")
        public var replenishmentDiscount: Amazon.`Selling Partner`.ListingsItems.ReplenishmentDiscount?
        @Named("quantityDiscountPlan")
        public var quantityDiscountPlan: Amazon.`Selling Partner`.ListingsItems.QuantityDiscountPlan?

        public init(
            marketplaceId: String,
            offerType: Amazon.`Selling Partner`.ListingsItems.ItemOfferByMarketplace.OfferType,
            price: Amazon.`Selling Partner`.ListingsItems.Money,
            points: Amazon.`Selling Partner`.ListingsItems.Points? = nil,
            audience: Amazon.`Selling Partner`.ListingsItems.Audience? = nil,
            replenishmentDiscount: Amazon.`Selling Partner`.ListingsItems.ReplenishmentDiscount? = nil,
            quantityDiscountPlan: Amazon.`Selling Partner`.ListingsItems.QuantityDiscountPlan? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.offerType = offerType
            self.price = price
            self.points = points
            self.audience = audience
            self.replenishmentDiscount = replenishmentDiscount
            self.quantityDiscountPlan = quantityDiscountPlan
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItems.ItemOfferByMarketplace.OfferType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "B2C": .b2c
            case "B2B": .b2b
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .b2c: "B2C"
        case .b2b: "B2B"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItems.ItemOfferByMarketplace {
    public enum OfferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case b2c
        case b2b
        case other(String)
    }
}
