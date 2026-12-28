public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompetitiveSummaryResponse: Hashable, Sendable, JSON.Coded {
        public var status: Amazon.SellingPartner.ProductPricing.HttpStatusLine
        public var body: Amazon.SellingPartner.ProductPricing.CompetitiveSummaryResponseBody

        public init(status: Amazon.SellingPartner.ProductPricing.HttpStatusLine, body: Amazon.SellingPartner.ProductPricing.CompetitiveSummaryResponseBody) {
            self.status = status
            self.body = body
        }
    }
}
