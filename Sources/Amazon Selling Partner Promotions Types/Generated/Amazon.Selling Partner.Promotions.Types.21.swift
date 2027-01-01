import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BenefitTier: Hashable, Sendable, JSON.Coded {
        @Named("purchaseCondition")
        public var purchaseCondition: Amazon.`Selling Partner`.Promotions.PurchaseCondition
        public var discount: Amazon.`Selling Partner`.Promotions.Discount

        public init(purchaseCondition: Amazon.`Selling Partner`.Promotions.PurchaseCondition, discount: Amazon.`Selling Partner`.Promotions.Discount) {
            self.purchaseCondition = purchaseCondition
            self.discount = discount
        }
    }
}
