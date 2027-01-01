import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerSKUIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("SellerId")
        public var sellerId: String
        @Named("SellerSKU")
        public var sellerSku: String

        public init(marketplaceId: String, sellerId: String, sellerSku: String) {
            self.marketplaceId = marketplaceId
            self.sellerId = sellerId
            self.sellerSku = sellerSku
        }
    }
}
