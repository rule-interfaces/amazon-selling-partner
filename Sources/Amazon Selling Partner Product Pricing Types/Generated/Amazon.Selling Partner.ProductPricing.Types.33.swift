import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promotion: Hashable, Sendable, JSON.Coded {
        @Named("promotionType")
        public var promotionType: String
        @Named("promotionSavings")
        public var promotionSavings: Amazon.`Selling Partner`.ProductPricing.PromotionSavings
        @Named("purchaseRequirements")
        public var purchaseRequirements: Amazon.`Selling Partner`.ProductPricing.PurchaseRequirements?

        public init(
            promotionType: String,
            promotionSavings: Amazon.`Selling Partner`.ProductPricing.PromotionSavings,
            purchaseRequirements: Amazon.`Selling Partner`.ProductPricing.PurchaseRequirements? = nil
        ) {
            self.promotionType = promotionType
            self.promotionSavings = promotionSavings
            self.purchaseRequirements = purchaseRequirements
        }
    }
}
