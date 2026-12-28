import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseCondition: Hashable, Sendable, JSON.Coded {
        @Named("quantityThreshold")
        public var quantityThreshold: Amazon.SellingPartner.Promotions.QuantityThreshold?
        @Named("amountThreshold")
        public var amountThreshold: Amazon.SellingPartner.Promotions.AmountThreshold?

        public init(quantityThreshold: Amazon.SellingPartner.Promotions.QuantityThreshold? = nil, amountThreshold: Amazon.SellingPartner.Promotions.AmountThreshold? = nil) {
            self.quantityThreshold = quantityThreshold
            self.amountThreshold = amountThreshold
        }
    }
}
