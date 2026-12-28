public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFeaturedOfferExpectedPriceBatchResponse: Hashable, Sendable, JSON.Coded {
        public var responses: [Amazon.SellingPartner.ProductPricing.FeaturedOfferExpectedPriceResponse]?

        public init(responses: [Amazon.SellingPartner.ProductPricing.FeaturedOfferExpectedPriceResponse]? = nil) {
            self.responses = responses
        }
    }
}
