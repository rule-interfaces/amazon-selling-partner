import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerMetadata: Hashable, Sendable, JSON.Coded {
        @Named("sellingPartnerId")
        public var sellingPartnerId: String?
        @Named("accountType")
        public var accountType: String?
        @Named("marketplaceId")
        public var marketplaceId: String?

        public init(sellingPartnerId: String? = nil, accountType: String? = nil, marketplaceId: String? = nil) {
            self.sellingPartnerId = sellingPartnerId
            self.accountType = accountType
            self.marketplaceId = marketplaceId
        }
    }
}
