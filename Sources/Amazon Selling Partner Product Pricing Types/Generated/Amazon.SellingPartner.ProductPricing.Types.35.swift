import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionSavings: Hashable, Sendable, JSON.Coded {
        public var discount: Amazon.SellingPartner.ProductPricing.PromotionDiscount?
        @Named("discountedPrice")
        public var discountedPrice: Amazon.SellingPartner.ProductPricing.MoneyType?

        public init(discount: Amazon.SellingPartner.ProductPricing.PromotionDiscount? = nil, discountedPrice: Amazon.SellingPartner.ProductPricing.MoneyType? = nil) {
            self.discount = discount
            self.discountedPrice = discountedPrice
        }
    }
}
