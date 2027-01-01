import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductTypeDefinitions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductType: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("displayName")
        public var displayName: String
        @Named("marketplaceIds")
        public var marketplaceIds: [String]

        public init(name: String, displayName: String, marketplaceIds: [String]) {
            self.name = name
            self.displayName = displayName
            self.marketplaceIds = marketplaceIds
        }
    }
}
