import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSalesRanksByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("classificationRanks")
        public var classificationRanks: [Amazon.`Selling Partner`.CatalogItems.ItemClassificationSalesRank]?
        @Named("displayGroupRanks")
        public var displayGroupRanks: [Amazon.`Selling Partner`.CatalogItems.ItemDisplayGroupSalesRank]?

        public init(
            marketplaceId: String,
            classificationRanks: [Amazon.`Selling Partner`.CatalogItems.ItemClassificationSalesRank]? = nil,
            displayGroupRanks: [Amazon.`Selling Partner`.CatalogItems.ItemDisplayGroupSalesRank]? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.classificationRanks = classificationRanks
            self.displayGroupRanks = displayGroupRanks
        }
    }
}
