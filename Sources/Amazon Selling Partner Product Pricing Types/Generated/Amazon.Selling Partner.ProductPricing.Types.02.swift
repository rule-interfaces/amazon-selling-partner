public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFeaturedOfferExpectedPriceBatchResponse: Hashable, Sendable, JSON.Coded {
        public var responses: [Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceResponse]?

        public init(responses: [Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceResponse]? = nil) {
            self.responses = responses
        }
    }
}
