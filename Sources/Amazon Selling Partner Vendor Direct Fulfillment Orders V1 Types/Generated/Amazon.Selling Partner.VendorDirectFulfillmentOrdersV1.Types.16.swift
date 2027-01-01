import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemQuantity: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        @Named("unitOfMeasure")
        public var unitOfMeasure: String?

        public init(amount: Int64? = nil, unitOfMeasure: String? = nil) {
            self.amount = amount
            self.unitOfMeasure = unitOfMeasure
        }
    }
}
