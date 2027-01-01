import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentifierType: Hashable, Sendable, JSON.Coded {
        @Named("MarketplaceASIN")
        public var marketplaceAsin: Amazon.`Selling Partner`.ProductPricingV0.ASINIdentifier
        @Named("SKUIdentifier")
        public var skuIdentifier: Amazon.`Selling Partner`.ProductPricingV0.SellerSKUIdentifier?

        public init(marketplaceAsin: Amazon.`Selling Partner`.ProductPricingV0.ASINIdentifier, skuIdentifier: Amazon.`Selling Partner`.ProductPricingV0.SellerSKUIdentifier? = nil) {
            self.marketplaceAsin = marketplaceAsin
            self.skuIdentifier = skuIdentifier
        }
    }
}
