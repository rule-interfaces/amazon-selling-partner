public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuantityThreshold: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var quantity: Int64

        public init(type: String, quantity: Int64) {
            self.type = type
            self.quantity = quantity
        }
    }
}
