import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPromotionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("totalResults")
        public var totalResults: Int64
        public var promotions: [Amazon.`Selling Partner`.Promotions.PromotionSummary]
        public var pagination: Amazon.`Selling Partner`.Promotions.Pagination?

        public init(totalResults: Int64, promotions: [Amazon.`Selling Partner`.Promotions.PromotionSummary], pagination: Amazon.`Selling Partner`.Promotions.Pagination? = nil) {
            self.totalResults = totalResults
            self.promotions = promotions
            self.pagination = pagination
        }
    }
}
