import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionSavings: Hashable, Sendable, JSON.Coded {
        public var discount: Amazon.`Selling Partner`.ProductPricing.PromotionDiscount?
        @Named("discountedPrice")
        public var discountedPrice: Amazon.`Selling Partner`.ProductPricing.MoneyType?

        public init(discount: Amazon.`Selling Partner`.ProductPricing.PromotionDiscount? = nil, discountedPrice: Amazon.`Selling Partner`.ProductPricing.MoneyType? = nil) {
            self.discount = discount
            self.discountedPrice = discountedPrice
        }
    }
}
