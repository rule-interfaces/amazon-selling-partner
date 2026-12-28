import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemImagesByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var images: [Amazon.SellingPartner.CatalogItemsV2020.ItemImage]

        public init(marketplaceId: String, images: [Amazon.SellingPartner.CatalogItemsV2020.ItemImage]) {
            self.marketplaceId = marketplaceId
            self.images = images
        }
    }
}
