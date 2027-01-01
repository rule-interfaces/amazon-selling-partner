import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemQuantity: Hashable, Sendable, JSON.Coded {
        @Named("unitOfMeasure")
        public var unitOfMeasure: String
        public var amount: Int64?

        public init(unitOfMeasure: String, amount: Int64? = nil) {
            self.unitOfMeasure = unitOfMeasure
            self.amount = amount
        }
    }
}
