import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemRelationshipsByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var relationships: [Amazon.SellingPartner.ListingsItems.ItemRelationship]

        public init(marketplaceId: String, relationships: [Amazon.SellingPartner.ListingsItems.ItemRelationship]) {
            self.marketplaceId = marketplaceId
            self.relationships = relationships
        }
    }
}
