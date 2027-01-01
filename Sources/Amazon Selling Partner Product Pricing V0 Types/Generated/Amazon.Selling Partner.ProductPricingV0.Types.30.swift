import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuantityDiscountPriceType: Hashable, Sendable, JSON.Coded {
        @Named("quantityTier")
        public var quantityTier: Int32
        @Named("quantityDiscountType")
        public var quantityDiscountType: String
        @Named("listingPrice")
        public var listingPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType

        public init(quantityTier: Int32, quantityDiscountType: String, listingPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType) {
            self.quantityTier = quantityTier
            self.quantityDiscountType = quantityDiscountType
            self.listingPrice = listingPrice
        }
    }
}
