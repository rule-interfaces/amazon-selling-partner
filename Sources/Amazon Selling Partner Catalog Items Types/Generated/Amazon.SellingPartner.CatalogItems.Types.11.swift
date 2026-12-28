import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSalesRanksByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("classificationRanks")
        public var classificationRanks: [Amazon.SellingPartner.CatalogItems.ItemClassificationSalesRank]?
        @Named("displayGroupRanks")
        public var displayGroupRanks: [Amazon.SellingPartner.CatalogItems.ItemDisplayGroupSalesRank]?

        public init(
            marketplaceId: String,
            classificationRanks: [Amazon.SellingPartner.CatalogItems.ItemClassificationSalesRank]? = nil,
            displayGroupRanks: [Amazon.SellingPartner.CatalogItems.ItemDisplayGroupSalesRank]? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.classificationRanks = classificationRanks
            self.displayGroupRanks = displayGroupRanks
        }
    }
}
