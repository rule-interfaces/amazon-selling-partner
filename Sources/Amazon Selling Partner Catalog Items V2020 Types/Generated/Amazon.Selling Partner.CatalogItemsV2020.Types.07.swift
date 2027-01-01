import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemProductTypeByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String?
        @Named("productType")
        public var productType: String?

        public init(marketplaceId: String? = nil, productType: String? = nil) {
            self.marketplaceId = marketplaceId
            self.productType = productType
        }
    }
}
