import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemDimensionsByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var item: Amazon.SellingPartner.CatalogItems.Dimensions?
        public var package: Amazon.SellingPartner.CatalogItems.Dimensions?

        public init(marketplaceId: String, item: Amazon.SellingPartner.CatalogItems.Dimensions? = nil, package: Amazon.SellingPartner.CatalogItems.Dimensions? = nil) {
            self.marketplaceId = marketplaceId
            self.item = item
            self.package = package
        }
    }
}
