public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseRequirements: Hashable, Sendable, JSON.Coded {
        public var condition: Amazon.`Selling Partner`.ProductPricing.PurchaseCondition?

        public init(condition: Amazon.`Selling Partner`.ProductPricing.PurchaseCondition? = nil) {
            self.condition = condition
        }
    }
}
