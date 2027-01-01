public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Pagination?
        public var orders: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Order]?

        public init(pagination: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Pagination? = nil, orders: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Order]? = nil) {
            self.pagination = pagination
            self.orders = orders
        }
    }
}
