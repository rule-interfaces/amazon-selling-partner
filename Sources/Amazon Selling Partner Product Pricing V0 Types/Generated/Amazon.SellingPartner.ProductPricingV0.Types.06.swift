public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetListingOffersBatchResponse: Hashable, Sendable, JSON.Coded {
        public var responses: [Amazon.SellingPartner.ProductPricingV0.ListingOffersResponse]?

        public init(responses: [Amazon.SellingPartner.ProductPricingV0.ListingOffersResponse]? = nil) {
            self.responses = responses
        }
    }
}
