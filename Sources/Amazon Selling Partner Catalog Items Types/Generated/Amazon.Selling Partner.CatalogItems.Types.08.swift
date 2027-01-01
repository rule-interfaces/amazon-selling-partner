import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemImagesByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var images: [Amazon.`Selling Partner`.CatalogItems.ItemImage]

        public init(marketplaceId: String, images: [Amazon.`Selling Partner`.CatalogItems.ItemImage]) {
            self.marketplaceId = marketplaceId
            self.images = images
        }
    }
}
