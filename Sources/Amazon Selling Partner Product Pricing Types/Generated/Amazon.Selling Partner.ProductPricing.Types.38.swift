import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseCondition: Hashable, Sendable, JSON.Coded {
        @Named("quantityThreshold")
        public var quantityThreshold: Amazon.`Selling Partner`.ProductPricing.QuantityThreshold?
        @Named("amountThreshold")
        public var amountThreshold: Amazon.`Selling Partner`.ProductPricing.AmountThreshold?

        public init(quantityThreshold: Amazon.`Selling Partner`.ProductPricing.QuantityThreshold? = nil, amountThreshold: Amazon.`Selling Partner`.ProductPricing.AmountThreshold? = nil) {
            self.quantityThreshold = quantityThreshold
            self.amountThreshold = amountThreshold
        }
    }
}
