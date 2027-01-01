import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderListStatus: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.`Selling Partner`.VendorOrders.Pagination?
        @Named("ordersStatus")
        public var ordersStatus: [Amazon.`Selling Partner`.VendorOrders.OrderStatus]?

        public init(pagination: Amazon.`Selling Partner`.VendorOrders.Pagination? = nil, ordersStatus: [Amazon.`Selling Partner`.VendorOrders.OrderStatus]? = nil) {
            self.pagination = pagination
            self.ordersStatus = ordersStatus
        }
    }
}
