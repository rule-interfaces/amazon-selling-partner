import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseCondition: Hashable, Sendable, JSON.Coded {
        @Named("quantityThreshold")
        public var quantityThreshold: Amazon.`Selling Partner`.Promotions.QuantityThreshold?
        @Named("amountThreshold")
        public var amountThreshold: Amazon.`Selling Partner`.Promotions.AmountThreshold?

        public init(quantityThreshold: Amazon.`Selling Partner`.Promotions.QuantityThreshold? = nil, amountThreshold: Amazon.`Selling Partner`.Promotions.AmountThreshold? = nil) {
            self.quantityThreshold = quantityThreshold
            self.amountThreshold = amountThreshold
        }
    }
}
