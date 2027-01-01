public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingOffersResponse: Hashable, Sendable, JSON.Coded {
        public var body: Amazon.`Selling Partner`.ProductPricingV0.GetOffersResponse
        public var headers: Amazon.`Selling Partner`.ProductPricingV0.HttpResponseHeaders?
        public var status: Amazon.`Selling Partner`.ProductPricingV0.GetOffersHttpStatusLine?
        public var request: Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequestParams?

        public init(
            body: Amazon.`Selling Partner`.ProductPricingV0.GetOffersResponse,
            headers: Amazon.`Selling Partner`.ProductPricingV0.HttpResponseHeaders? = nil,
            status: Amazon.`Selling Partner`.ProductPricingV0.GetOffersHttpStatusLine? = nil,
            request: Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequestParams? = nil
        ) {
            self.body = body
            self.headers = headers
            self.status = status
            self.request = request
        }
    }
}
