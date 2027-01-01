public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetItemOffersBatchResponse: Hashable, Sendable, JSON.Coded {
        public var responses: [Amazon.`Selling Partner`.ProductPricingV0.ItemOffersResponse]?

        public init(responses: [Amazon.`Selling Partner`.ProductPricingV0.ItemOffersResponse]? = nil) {
            self.responses = responses
        }
    }
}
