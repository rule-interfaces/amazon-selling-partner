public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrdersResponse: Hashable, Sendable, JSON.Coded {
        public var orders: [Amazon.`Selling Partner`.FulfillmentOutbound.FulfillmentOrder]
        public var pagination: Amazon.`Selling Partner`.FulfillmentOutbound.Pagination?

        public init(orders: [Amazon.`Selling Partner`.FulfillmentOutbound.FulfillmentOrder], pagination: Amazon.`Selling Partner`.FulfillmentOutbound.Pagination? = nil) {
            self.orders = orders
            self.pagination = pagination
        }
    }
}
