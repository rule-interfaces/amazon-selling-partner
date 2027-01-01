import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSalesRanksByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var ranks: [Amazon.`Selling Partner`.CatalogItemsV2020.ItemSalesRank]

        public init(marketplaceId: String, ranks: [Amazon.`Selling Partner`.CatalogItemsV2020.ItemSalesRank]) {
            self.marketplaceId = marketplaceId
            self.ranks = ranks
        }
    }
}
