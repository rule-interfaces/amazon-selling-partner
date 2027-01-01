import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemDimensionsByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var item: Amazon.`Selling Partner`.CatalogItems.Dimensions?
        public var package: Amazon.`Selling Partner`.CatalogItems.Dimensions?

        public init(marketplaceId: String, item: Amazon.`Selling Partner`.CatalogItems.Dimensions? = nil, package: Amazon.`Selling Partner`.CatalogItems.Dimensions? = nil) {
            self.marketplaceId = marketplaceId
            self.item = item
            self.package = package
        }
    }
}
