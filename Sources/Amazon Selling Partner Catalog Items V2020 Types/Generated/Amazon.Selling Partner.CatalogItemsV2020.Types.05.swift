import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemIdentifiersByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var identifiers: [Amazon.`Selling Partner`.CatalogItemsV2020.ItemIdentifier]

        public init(marketplaceId: String, identifiers: [Amazon.`Selling Partner`.CatalogItemsV2020.ItemIdentifier]) {
            self.marketplaceId = marketplaceId
            self.identifiers = identifiers
        }
    }
}
