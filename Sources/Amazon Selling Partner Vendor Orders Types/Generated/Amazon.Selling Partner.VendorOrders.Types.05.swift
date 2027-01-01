public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPurchaseOrdersStatusResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.VendorOrders.OrderListStatus?
        public var errors: [Amazon.`Selling Partner`.VendorOrders.Error]?

        public init(payload: Amazon.`Selling Partner`.VendorOrders.OrderListStatus? = nil, errors: [Amazon.`Selling Partner`.VendorOrders.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
