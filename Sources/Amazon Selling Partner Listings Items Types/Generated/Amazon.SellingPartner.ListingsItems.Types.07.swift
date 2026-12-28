import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemOfferByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("offerType")
        public var offerType: Amazon.SellingPartner.ListingsItems.ItemOfferByMarketplace.OfferType
        public var price: Amazon.SellingPartner.ListingsItems.Money
        public var points: Amazon.SellingPartner.ListingsItems.Points?
        public var audience: Amazon.SellingPartner.ListingsItems.Audience?
        @Named("replenishmentDiscount")
        public var replenishmentDiscount: Amazon.SellingPartner.ListingsItems.ReplenishmentDiscount?
        @Named("quantityDiscountPlan")
        public var quantityDiscountPlan: Amazon.SellingPartner.ListingsItems.QuantityDiscountPlan?

        public init(
            marketplaceId: String,
            offerType: Amazon.SellingPartner.ListingsItems.ItemOfferByMarketplace.OfferType,
            price: Amazon.SellingPartner.ListingsItems.Money,
            points: Amazon.SellingPartner.ListingsItems.Points? = nil,
            audience: Amazon.SellingPartner.ListingsItems.Audience? = nil,
            replenishmentDiscount: Amazon.SellingPartner.ListingsItems.ReplenishmentDiscount? = nil,
            quantityDiscountPlan: Amazon.SellingPartner.ListingsItems.QuantityDiscountPlan? = nil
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

extension Amazon.SellingPartner.ListingsItems.ItemOfferByMarketplace.OfferType {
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

extension Amazon.SellingPartner.ListingsItems.ItemOfferByMarketplace {
    public enum OfferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case b2c
        case b2b
        case other(String)
    }
}
