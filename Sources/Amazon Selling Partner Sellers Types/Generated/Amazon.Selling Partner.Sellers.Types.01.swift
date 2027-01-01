public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Sellers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMarketplaceParticipationsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: [Amazon.`Selling Partner`.Sellers.MarketplaceParticipation]?
        public var errors: [Amazon.`Selling Partner`.Sellers.Error]?

        public init(payload: [Amazon.`Selling Partner`.Sellers.MarketplaceParticipation]? = nil, errors: [Amazon.`Selling Partner`.Sellers.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
