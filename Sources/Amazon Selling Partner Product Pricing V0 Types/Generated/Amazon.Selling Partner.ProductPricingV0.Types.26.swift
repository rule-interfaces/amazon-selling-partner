import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuyBoxPriceType: Hashable, Sendable, JSON.Coded {
        public var condition: String
        @Named("LandedPrice")
        public var landedPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType
        @Named("ListingPrice")
        public var listingPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType
        @Named("Shipping")
        public var shipping: Amazon.`Selling Partner`.ProductPricingV0.MoneyType
        @Named("offerType")
        public var offerType: Amazon.`Selling Partner`.ProductPricingV0.BuyBoxPriceType.OfferType?
        @Named("quantityTier")
        public var quantityTier: Int32?
        @Named("quantityDiscountType")
        public var quantityDiscountType: String?
        @Named("Points")
        public var points: Amazon.`Selling Partner`.ProductPricingV0.Points?
        @Named("sellerId")
        public var sellerId: String?

        public init(
            condition: String,
            landedPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType,
            listingPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType,
            shipping: Amazon.`Selling Partner`.ProductPricingV0.MoneyType,
            offerType: Amazon.`Selling Partner`.ProductPricingV0.BuyBoxPriceType.OfferType? = nil,
            quantityTier: Int32? = nil,
            quantityDiscountType: String? = nil,
            points: Amazon.`Selling Partner`.ProductPricingV0.Points? = nil,
            sellerId: String? = nil
        ) {
            self.condition = condition
            self.landedPrice = landedPrice
            self.listingPrice = listingPrice
            self.shipping = shipping
            self.offerType = offerType
            self.quantityTier = quantityTier
            self.quantityDiscountType = quantityDiscountType
            self.points = points
            self.sellerId = sellerId
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.BuyBoxPriceType.OfferType {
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

extension Amazon.`Selling Partner`.ProductPricingV0.BuyBoxPriceType {
    public enum OfferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case b2c
        case b2b
        case other(String)
    }
}
