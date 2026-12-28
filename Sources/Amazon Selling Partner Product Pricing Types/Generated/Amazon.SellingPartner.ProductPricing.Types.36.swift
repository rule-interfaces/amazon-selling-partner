public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseRequirements: Hashable, Sendable, JSON.Coded {
        public var condition: Amazon.SellingPartner.ProductPricing.PurchaseCondition?

        public init(condition: Amazon.SellingPartner.ProductPricing.PurchaseCondition? = nil) {
            self.condition = condition
        }
    }
}
