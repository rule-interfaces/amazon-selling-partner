import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartnerMetadata: Hashable, Sendable, JSON.Coded {
        @Named("partnerId")
        public var partnerId: String?
        @Named("accountType")
        public var accountType: String?
        @Named("marketplaceId")
        public var marketplaceId: String?

        public init(partnerId: String? = nil, accountType: String? = nil, marketplaceId: String? = nil) {
            self.partnerId = partnerId
            self.accountType = accountType
            self.marketplaceId = marketplaceId
        }
    }
}
