public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetItemOffersBatchResponse: Hashable, Sendable, JSON.Coded {
        public var responses: [Amazon.SellingPartner.ProductPricingV0.ItemOffersResponse]?

        public init(responses: [Amazon.SellingPartner.ProductPricingV0.ItemOffersResponse]? = nil) {
            self.responses = responses
        }
    }
}
