import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceAsinFilter: Hashable, Sendable, JSON.Coded {
        public var asins: [String]
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(asins: [String], marketplaceId: String) {
            self.asins = asins
            self.marketplaceId = marketplaceId
        }
    }
}
