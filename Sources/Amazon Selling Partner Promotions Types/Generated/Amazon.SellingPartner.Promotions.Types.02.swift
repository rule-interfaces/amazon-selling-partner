import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPromotionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("totalResults")
        public var totalResults: Int64
        public var promotions: [Amazon.SellingPartner.Promotions.PromotionSummary]
        public var pagination: Amazon.SellingPartner.Promotions.Pagination?

        public init(totalResults: Int64, promotions: [Amazon.SellingPartner.Promotions.PromotionSummary], pagination: Amazon.SellingPartner.Promotions.Pagination? = nil) {
            self.totalResults = totalResults
            self.promotions = promotions
            self.pagination = pagination
        }
    }
}
