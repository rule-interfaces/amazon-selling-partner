import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promotion: Hashable, Sendable, JSON.Coded {
        @Named("promotionType")
        public var promotionType: String
        @Named("promotionSavings")
        public var promotionSavings: Amazon.SellingPartner.ProductPricing.PromotionSavings
        @Named("purchaseRequirements")
        public var purchaseRequirements: Amazon.SellingPartner.ProductPricing.PurchaseRequirements?

        public init(
            promotionType: String,
            promotionSavings: Amazon.SellingPartner.ProductPricing.PromotionSavings,
            purchaseRequirements: Amazon.SellingPartner.ProductPricing.PurchaseRequirements? = nil
        ) {
            self.promotionType = promotionType
            self.promotionSavings = promotionSavings
            self.purchaseRequirements = purchaseRequirements
        }
    }
}
