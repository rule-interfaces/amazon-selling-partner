public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingOffersResponse: Hashable, Sendable, JSON.Coded {
        public var body: Amazon.SellingPartner.ProductPricingV0.GetOffersResponse
        public var headers: Amazon.SellingPartner.ProductPricingV0.HttpResponseHeaders?
        public var status: Amazon.SellingPartner.ProductPricingV0.GetOffersHttpStatusLine?
        public var request: Amazon.SellingPartner.ProductPricingV0.ListingOffersRequestParams?

        public init(
            body: Amazon.SellingPartner.ProductPricingV0.GetOffersResponse,
            headers: Amazon.SellingPartner.ProductPricingV0.HttpResponseHeaders? = nil,
            status: Amazon.SellingPartner.ProductPricingV0.GetOffersHttpStatusLine? = nil,
            request: Amazon.SellingPartner.ProductPricingV0.ListingOffersRequestParams? = nil
        ) {
            self.body = body
            self.headers = headers
            self.status = status
            self.request = request
        }
    }
}
