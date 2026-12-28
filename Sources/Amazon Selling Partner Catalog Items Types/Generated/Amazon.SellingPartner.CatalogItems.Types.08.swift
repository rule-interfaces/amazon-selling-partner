import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemImagesByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var images: [Amazon.SellingPartner.CatalogItems.ItemImage]

        public init(marketplaceId: String, images: [Amazon.SellingPartner.CatalogItems.ItemImage]) {
            self.marketplaceId = marketplaceId
            self.images = images
        }
    }
}
