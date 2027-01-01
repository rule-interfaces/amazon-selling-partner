import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASINIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("ASIN")
        public var asin: String

        public init(marketplaceId: String, asin: String) {
            self.marketplaceId = marketplaceId
            self.asin = asin
        }
    }
}
