import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LowestPriceType: Hashable, Sendable, JSON.Coded {
        public var condition: String
        @Named("fulfillmentChannel")
        public var fulfillmentChannel: String
        @Named("ListingPrice")
        public var listingPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType
        @Named("offerType")
        public var offerType: Amazon.`Selling Partner`.ProductPricingV0.LowestPriceType.OfferType?
        @Named("quantityTier")
        public var quantityTier: Int32?
        @Named("quantityDiscountType")
        public var quantityDiscountType: String?
        @Named("LandedPrice")
        public var landedPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType?
        @Named("Shipping")
        public var shipping: Amazon.`Selling Partner`.ProductPricingV0.MoneyType?
        @Named("Points")
        public var points: Amazon.`Selling Partner`.ProductPricingV0.Points?

        public init(
            condition: String,
            fulfillmentChannel: String,
            listingPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType,
            offerType: Amazon.`Selling Partner`.ProductPricingV0.LowestPriceType.OfferType? = nil,
            quantityTier: Int32? = nil,
            quantityDiscountType: String? = nil,
            landedPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType? = nil,
            shipping: Amazon.`Selling Partner`.ProductPricingV0.MoneyType? = nil,
            points: Amazon.`Selling Partner`.ProductPricingV0.Points? = nil
        ) {
            self.condition = condition
            self.fulfillmentChannel = fulfillmentChannel
            self.listingPrice = listingPrice
            self.offerType = offerType
            self.quantityTier = quantityTier
            self.quantityDiscountType = quantityDiscountType
            self.landedPrice = landedPrice
            self.shipping = shipping
            self.points = points
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.LowestPriceType.OfferType {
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

extension Amazon.`Selling Partner`.ProductPricingV0.LowestPriceType {
    public enum OfferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case b2c
        case b2b
        case other(String)
    }
}
