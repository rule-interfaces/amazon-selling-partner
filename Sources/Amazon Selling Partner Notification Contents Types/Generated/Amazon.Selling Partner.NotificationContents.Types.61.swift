import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingHealthSalesRank: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryId")
        public var productCategoryId: String
        public var rank: Int64

        public init(productCategoryId: String, rank: Int64) {
            self.productCategoryId = productCategoryId
            self.rank = rank
        }
    }
}
