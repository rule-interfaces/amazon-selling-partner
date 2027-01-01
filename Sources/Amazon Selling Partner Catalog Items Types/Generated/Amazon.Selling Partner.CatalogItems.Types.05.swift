import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemBrowseClassificationsByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var classifications: [Amazon.`Selling Partner`.CatalogItems.ItemBrowseClassification]?

        public init(marketplaceId: String, classifications: [Amazon.`Selling Partner`.CatalogItems.ItemBrowseClassification]? = nil) {
            self.marketplaceId = marketplaceId
            self.classifications = classifications
        }
    }
}
