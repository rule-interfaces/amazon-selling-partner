import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceType: Hashable, Sendable, JSON.Coded {
        @Named("ListingPrice")
        public var listingPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType
        @Named("LandedPrice")
        public var landedPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType?
        @Named("Shipping")
        public var shipping: Amazon.`Selling Partner`.ProductPricingV0.MoneyType?
        @Named("Points")
        public var points: Amazon.`Selling Partner`.ProductPricingV0.Points?

        public init(
            listingPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType,
            landedPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType? = nil,
            shipping: Amazon.`Selling Partner`.ProductPricingV0.MoneyType? = nil,
            points: Amazon.`Selling Partner`.ProductPricingV0.Points? = nil
        ) {
            self.listingPrice = listingPrice
            self.landedPrice = landedPrice
            self.shipping = shipping
            self.points = points
        }
    }
}
