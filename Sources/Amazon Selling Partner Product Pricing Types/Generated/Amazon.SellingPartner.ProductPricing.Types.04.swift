public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompetitiveSummaryBatchResponse: Hashable, Sendable, JSON.Coded {
        public var responses: [Amazon.SellingPartner.ProductPricing.CompetitiveSummaryResponse]

        public init(responses: [Amazon.SellingPartner.ProductPricing.CompetitiveSummaryResponse]) {
            self.responses = responses
        }
    }
}
