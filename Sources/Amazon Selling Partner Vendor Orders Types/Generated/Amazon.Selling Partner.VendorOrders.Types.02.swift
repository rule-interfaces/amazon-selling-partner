public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPurchaseOrderResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.VendorOrders.Order?
        public var errors: [Amazon.`Selling Partner`.VendorOrders.Error]?

        @inline(never)
        public init(payload: Amazon.`Selling Partner`.VendorOrders.Order? = nil, errors: [Amazon.`Selling Partner`.VendorOrders.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
