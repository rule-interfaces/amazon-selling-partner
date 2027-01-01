import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompetitivePriceType: Hashable, Sendable, JSON.Coded {
        @Named("CompetitivePriceId")
        public var competitivePriceId: String
        @Named("Price")
        public var price: Amazon.`Selling Partner`.ProductPricingV0.PriceType
        public var condition: String?
        public var subcondition: String?
        @Named("offerType")
        public var offerType: Amazon.`Selling Partner`.ProductPricingV0.CompetitivePriceType.OfferType?
        @Named("quantityTier")
        public var quantityTier: Int32?
        @Named("quantityDiscountType")
        public var quantityDiscountType: String?
        @Named("sellerId")
        public var sellerId: String?
        @Named("belongsToRequester")
        public var belongsToRequester: Bool?

        public init(
            competitivePriceId: String,
            price: Amazon.`Selling Partner`.ProductPricingV0.PriceType,
            condition: String? = nil,
            subcondition: String? = nil,
            offerType: Amazon.`Selling Partner`.ProductPricingV0.CompetitivePriceType.OfferType? = nil,
            quantityTier: Int32? = nil,
            quantityDiscountType: String? = nil,
            sellerId: String? = nil,
            belongsToRequester: Bool? = nil
        ) {
            self.competitivePriceId = competitivePriceId
            self.price = price
            self.condition = condition
            self.subcondition = subcondition
            self.offerType = offerType
            self.quantityTier = quantityTier
            self.quantityDiscountType = quantityDiscountType
            self.sellerId = sellerId
            self.belongsToRequester = belongsToRequester
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.CompetitivePriceType.OfferType {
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

extension Amazon.`Selling Partner`.ProductPricingV0.CompetitivePriceType {
    public enum OfferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case b2c
        case b2b
        case other(String)
    }
}
