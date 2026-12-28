public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrdersResponse: Hashable, Sendable, JSON.Coded {
        public var orders: [Amazon.SellingPartner.FulfillmentOutbound.FulfillmentOrder]
        public var pagination: Amazon.SellingPartner.FulfillmentOutbound.Pagination?

        public init(orders: [Amazon.SellingPartner.FulfillmentOutbound.FulfillmentOrder], pagination: Amazon.SellingPartner.FulfillmentOutbound.Pagination? = nil) {
            self.orders = orders
            self.pagination = pagination
        }
    }
}
