public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Pagination?
        public var orders: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Order]?

        public init(pagination: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Pagination? = nil, orders: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Order]? = nil) {
            self.pagination = pagination
            self.orders = orders
        }
    }
}
