public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.SellingPartner.VendorDirectFulfillmentOrders.Pagination?
        public var orders: [Amazon.SellingPartner.VendorDirectFulfillmentOrders.Order]?

        public init(pagination: Amazon.SellingPartner.VendorDirectFulfillmentOrders.Pagination? = nil, orders: [Amazon.SellingPartner.VendorDirectFulfillmentOrders.Order]? = nil) {
            self.pagination = pagination
            self.orders = orders
        }
    }
}
