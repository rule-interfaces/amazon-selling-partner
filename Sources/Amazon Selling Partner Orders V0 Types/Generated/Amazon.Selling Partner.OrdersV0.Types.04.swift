public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrderItemsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.OrdersV0.OrderItemsList?
        public var errors: [Amazon.`Selling Partner`.OrdersV0.Error]?

        public init(payload: Amazon.`Selling Partner`.OrdersV0.OrderItemsList? = nil, errors: [Amazon.`Selling Partner`.OrdersV0.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
