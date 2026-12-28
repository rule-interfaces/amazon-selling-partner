import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseCondition: Hashable, Sendable, JSON.Coded {
        @Named("quantityThreshold")
        public var quantityThreshold: Amazon.SellingPartner.ProductPricing.QuantityThreshold?
        @Named("amountThreshold")
        public var amountThreshold: Amazon.SellingPartner.ProductPricing.AmountThreshold?

        public init(quantityThreshold: Amazon.SellingPartner.ProductPricing.QuantityThreshold? = nil, amountThreshold: Amazon.SellingPartner.ProductPricing.AmountThreshold? = nil) {
            self.quantityThreshold = quantityThreshold
            self.amountThreshold = amountThreshold
        }
    }
}
