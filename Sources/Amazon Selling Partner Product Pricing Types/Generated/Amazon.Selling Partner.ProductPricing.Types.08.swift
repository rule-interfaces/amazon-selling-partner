public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompetitiveSummaryResponse: Hashable, Sendable, JSON.Coded {
        public var status: Amazon.`Selling Partner`.ProductPricing.HttpStatusLine
        public var body: Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryResponseBody

        public init(status: Amazon.`Selling Partner`.ProductPricing.HttpStatusLine, body: Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryResponseBody) {
            self.status = status
            self.body = body
        }
    }
}
