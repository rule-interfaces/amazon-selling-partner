public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemOffersResponse: Hashable, Sendable, JSON.Coded {
        public var body: Amazon.SellingPartner.ProductPricingV0.GetOffersResponse
        public var request: Amazon.SellingPartner.ProductPricingV0.ItemOffersRequestParams
        public var headers: Amazon.SellingPartner.ProductPricingV0.HttpResponseHeaders?
        public var status: Amazon.SellingPartner.ProductPricingV0.GetOffersHttpStatusLine?

        public init(
            body: Amazon.SellingPartner.ProductPricingV0.GetOffersResponse,
            request: Amazon.SellingPartner.ProductPricingV0.ItemOffersRequestParams,
            headers: Amazon.SellingPartner.ProductPricingV0.HttpResponseHeaders? = nil,
            status: Amazon.SellingPartner.ProductPricingV0.GetOffersHttpStatusLine? = nil
        ) {
            self.body = body
            self.request = request
            self.headers = headers
            self.status = status
        }
    }
}
