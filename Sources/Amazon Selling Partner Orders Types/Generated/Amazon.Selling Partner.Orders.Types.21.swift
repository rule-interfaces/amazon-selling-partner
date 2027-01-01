public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderProceedsBreakdown: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var subtotal: Amazon.`Selling Partner`.Orders.Money
        public var status: String?

        public init(type: String, subtotal: Amazon.`Selling Partner`.Orders.Money, status: String? = nil) {
            self.type = type
            self.subtotal = subtotal
            self.status = status
        }
    }
}
