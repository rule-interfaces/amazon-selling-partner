public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturedOfferExpectedPriceResponse: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]
        public var status: Amazon.SellingPartner.ProductPricing.HttpStatusLine
        public var request: Amazon.SellingPartner.ProductPricing.FeaturedOfferExpectedPriceRequestParams
        public var body: Amazon.SellingPartner.ProductPricing.FeaturedOfferExpectedPriceResponseBody?

        public init(
            headers: [String: String],
            status: Amazon.SellingPartner.ProductPricing.HttpStatusLine,
            request: Amazon.SellingPartner.ProductPricing.FeaturedOfferExpectedPriceRequestParams,
            body: Amazon.SellingPartner.ProductPricing.FeaturedOfferExpectedPriceResponseBody? = nil
        ) {
            self.headers = headers
            self.status = status
            self.request = request
            self.body = body
        }
    }
}
