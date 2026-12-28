import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentifierType: Hashable, Sendable, JSON.Coded {
        @Named("MarketplaceASIN")
        public var marketplaceAsin: Amazon.SellingPartner.ProductPricingV0.ASINIdentifier
        @Named("SKUIdentifier")
        public var skuIdentifier: Amazon.SellingPartner.ProductPricingV0.SellerSKUIdentifier?

        public init(marketplaceAsin: Amazon.SellingPartner.ProductPricingV0.ASINIdentifier, skuIdentifier: Amazon.SellingPartner.ProductPricingV0.SellerSKUIdentifier? = nil) {
            self.marketplaceAsin = marketplaceAsin
            self.skuIdentifier = skuIdentifier
        }
    }
}
