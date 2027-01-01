import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogReference: Hashable, Sendable, JSON.Coded {
        @Named("catalogId")
        public var catalogId: String
        @Named("marketplaceIds")
        public var marketplaceIds: [String]?

        public init(catalogId: String, marketplaceIds: [String]? = nil) {
            self.catalogId = catalogId
            self.marketplaceIds = marketplaceIds
        }
    }
}
