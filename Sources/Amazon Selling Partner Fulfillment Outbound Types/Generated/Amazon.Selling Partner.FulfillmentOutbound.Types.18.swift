public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrderResponse: Hashable, Sendable, JSON.Coded {
        public var order: Amazon.`Selling Partner`.FulfillmentOutbound.FulfillmentOrder

        public init(order: Amazon.`Selling Partner`.FulfillmentOutbound.FulfillmentOrder) {
            self.order = order
        }
    }
}
