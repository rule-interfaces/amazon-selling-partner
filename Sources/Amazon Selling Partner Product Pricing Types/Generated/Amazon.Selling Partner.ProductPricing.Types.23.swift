import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturedOfferExpectedPrice: Hashable, Sendable, JSON.Coded {
        @Named("listingPrice")
        public var listingPrice: Amazon.`Selling Partner`.ProductPricing.MoneyType
        public var points: Amazon.`Selling Partner`.ProductPricing.Points?

        public init(listingPrice: Amazon.`Selling Partner`.ProductPricing.MoneyType, points: Amazon.`Selling Partner`.ProductPricing.Points? = nil) {
            self.listingPrice = listingPrice
            self.points = points
        }
    }
}
