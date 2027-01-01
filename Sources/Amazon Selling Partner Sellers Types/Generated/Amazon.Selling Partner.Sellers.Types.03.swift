import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Sellers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceParticipation: Hashable, Sendable, JSON.Coded {
        public var marketplace: Amazon.`Selling Partner`.Sellers.Marketplace
        public var participation: Amazon.`Selling Partner`.Sellers.Participation
        @Named("storeName")
        public var storeName: String

        public init(marketplace: Amazon.`Selling Partner`.Sellers.Marketplace, participation: Amazon.`Selling Partner`.Sellers.Participation, storeName: String) {
            self.marketplace = marketplace
            self.participation = participation
            self.storeName = storeName
        }
    }
}
