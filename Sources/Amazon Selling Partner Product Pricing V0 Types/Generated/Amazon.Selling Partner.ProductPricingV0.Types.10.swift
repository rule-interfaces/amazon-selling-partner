public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemOffersResponse: Hashable, Sendable, JSON.Coded {
        public var body: Amazon.`Selling Partner`.ProductPricingV0.GetOffersResponse
        public var request: Amazon.`Selling Partner`.ProductPricingV0.ItemOffersRequestParams
        public var headers: Amazon.`Selling Partner`.ProductPricingV0.HttpResponseHeaders?
        public var status: Amazon.`Selling Partner`.ProductPricingV0.GetOffersHttpStatusLine?

        public init(
            body: Amazon.`Selling Partner`.ProductPricingV0.GetOffersResponse,
            request: Amazon.`Selling Partner`.ProductPricingV0.ItemOffersRequestParams,
            headers: Amazon.`Selling Partner`.ProductPricingV0.HttpResponseHeaders? = nil,
            status: Amazon.`Selling Partner`.ProductPricingV0.GetOffersHttpStatusLine? = nil
        ) {
            self.body = body
            self.request = request
            self.headers = headers
            self.status = status
        }
    }
}
