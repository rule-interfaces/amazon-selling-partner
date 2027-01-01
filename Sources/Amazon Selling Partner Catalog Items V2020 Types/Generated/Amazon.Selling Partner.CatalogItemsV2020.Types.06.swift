import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemImagesByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var images: [Amazon.`Selling Partner`.CatalogItemsV2020.ItemImage]

        public init(marketplaceId: String, images: [Amazon.`Selling Partner`.CatalogItemsV2020.ItemImage]) {
            self.marketplaceId = marketplaceId
            self.images = images
        }
    }
}
