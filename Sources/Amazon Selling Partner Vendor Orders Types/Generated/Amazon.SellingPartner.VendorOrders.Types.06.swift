public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.SellingPartner.VendorOrders.Pagination?
        public var orders: [Amazon.SellingPartner.VendorOrders.Order]?

        public init(pagination: Amazon.SellingPartner.VendorOrders.Pagination? = nil, orders: [Amazon.SellingPartner.VendorOrders.Order]? = nil) {
            self.pagination = pagination
            self.orders = orders
        }
    }
}
