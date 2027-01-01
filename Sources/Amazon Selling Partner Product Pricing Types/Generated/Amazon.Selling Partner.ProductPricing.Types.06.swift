public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturedOfferExpectedPriceResponse: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]
        public var status: Amazon.`Selling Partner`.ProductPricing.HttpStatusLine
        public var request: Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceRequestParams
        public var body: Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceResponseBody?

        public init(
            headers: [String: String],
            status: Amazon.`Selling Partner`.ProductPricing.HttpStatusLine,
            request: Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceRequestParams,
            body: Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceResponseBody? = nil
        ) {
            self.headers = headers
            self.status = status
            self.request = request
            self.body = body
        }
    }
}
