public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MskuQuantity: Hashable, Sendable, JSON.Coded {
        public var msku: String
        public var quantity: Int64

        public init(msku: String, quantity: Int64) {
            self.msku = msku
            self.quantity = quantity
        }
    }
}
