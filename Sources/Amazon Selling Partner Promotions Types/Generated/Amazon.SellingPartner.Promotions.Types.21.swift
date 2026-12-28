import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BenefitTier: Hashable, Sendable, JSON.Coded {
        @Named("purchaseCondition")
        public var purchaseCondition: Amazon.SellingPartner.Promotions.PurchaseCondition
        public var discount: Amazon.SellingPartner.Promotions.Discount

        public init(purchaseCondition: Amazon.SellingPartner.Promotions.PurchaseCondition, discount: Amazon.SellingPartner.Promotions.Discount) {
            self.purchaseCondition = purchaseCondition
            self.discount = discount
        }
    }
}
