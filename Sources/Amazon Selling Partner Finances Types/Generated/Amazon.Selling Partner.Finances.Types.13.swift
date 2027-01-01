import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceDetails: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String?
        @Named("marketplaceName")
        public var marketplaceName: String?

        public init(marketplaceId: String? = nil, marketplaceName: String? = nil) {
            self.marketplaceId = marketplaceId
            self.marketplaceName = marketplaceName
        }
    }
}
