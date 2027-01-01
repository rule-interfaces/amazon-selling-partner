import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemIdentifiersByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String?
        public var asin: String?

        public init(marketplaceId: String? = nil, asin: String? = nil) {
            self.marketplaceId = marketplaceId
            self.asin = asin
        }
    }
}
