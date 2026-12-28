import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemBrowseClassificationsByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var classifications: [Amazon.SellingPartner.CatalogItems.ItemBrowseClassification]?

        public init(marketplaceId: String, classifications: [Amazon.SellingPartner.CatalogItems.ItemBrowseClassification]? = nil) {
            self.marketplaceId = marketplaceId
            self.classifications = classifications
        }
    }
}
