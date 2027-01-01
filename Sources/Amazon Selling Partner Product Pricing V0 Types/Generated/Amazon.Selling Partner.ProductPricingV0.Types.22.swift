import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalesRankType: Hashable, Sendable, JSON.Coded {
        @Named("ProductCategoryId")
        public var productCategoryId: String
        @Named("Rank")
        public var rank: Int32

        public init(productCategoryId: String, rank: Int32) {
            self.productCategoryId = productCategoryId
            self.rank = rank
        }
    }
}
