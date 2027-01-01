public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrderResponse: Hashable, Sendable, JSON.Coded {
        public var order: Amazon.`Selling Partner`.Orders.Order

        @inline(never)
        public init(order: Amazon.`Selling Partner`.Orders.Order) {
            self.order = order
        }
    }
}
