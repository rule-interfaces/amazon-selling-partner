public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPurchaseOrdersResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.VendorOrders.OrderList?
        public var errors: [Amazon.`Selling Partner`.VendorOrders.Error]?

        public init(payload: Amazon.`Selling Partner`.VendorOrders.OrderList? = nil, errors: [Amazon.`Selling Partner`.VendorOrders.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
