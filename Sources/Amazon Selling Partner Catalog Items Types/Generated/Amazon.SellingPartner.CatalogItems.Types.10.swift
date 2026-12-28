import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemRelationshipsByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var relationships: [Amazon.SellingPartner.CatalogItems.ItemRelationship]

        public init(marketplaceId: String, relationships: [Amazon.SellingPartner.CatalogItems.ItemRelationship]) {
            self.marketplaceId = marketplaceId
            self.relationships = relationships
        }
    }
}
