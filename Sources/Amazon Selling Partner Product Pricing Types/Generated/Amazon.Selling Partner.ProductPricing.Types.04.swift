public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompetitiveSummaryBatchResponse: Hashable, Sendable, JSON.Coded {
        public var responses: [Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryResponse]

        public init(responses: [Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryResponse]) {
            self.responses = responses
        }
    }
}
