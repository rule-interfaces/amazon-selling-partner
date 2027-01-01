import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturedOfferExpectedPriceRequestParams: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var sku: String
        public var segment: Amazon.`Selling Partner`.ProductPricing.Segment?

        public init(marketplaceId: String, sku: String, segment: Amazon.`Selling Partner`.ProductPricing.Segment? = nil) {
            self.marketplaceId = marketplaceId
            self.sku = sku
            self.segment = segment
        }
    }
}
