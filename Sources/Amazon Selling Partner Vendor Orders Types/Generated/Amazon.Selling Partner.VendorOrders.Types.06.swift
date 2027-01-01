public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.`Selling Partner`.VendorOrders.Pagination?
        public var orders: [Amazon.`Selling Partner`.VendorOrders.Order]?

        public init(pagination: Amazon.`Selling Partner`.VendorOrders.Pagination? = nil, orders: [Amazon.`Selling Partner`.VendorOrders.Order]? = nil) {
            self.pagination = pagination
            self.orders = orders
        }
    }
}
