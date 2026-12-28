import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Sellers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceParticipation: Hashable, Sendable, JSON.Coded {
        public var marketplace: Amazon.SellingPartner.Sellers.Marketplace
        public var participation: Amazon.SellingPartner.Sellers.Participation
        @Named("storeName")
        public var storeName: String

        public init(marketplace: Amazon.SellingPartner.Sellers.Marketplace, participation: Amazon.SellingPartner.Sellers.Participation, storeName: String) {
            self.marketplace = marketplace
            self.participation = participation
            self.storeName = storeName
        }
    }
}
