import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemIdentifiersByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var identifiers: [Amazon.SellingPartner.CatalogItems.ItemIdentifier]

        public init(marketplaceId: String, identifiers: [Amazon.SellingPartner.CatalogItems.ItemIdentifier]) {
            self.marketplaceId = marketplaceId
            self.identifiers = identifiers
        }
    }
}
