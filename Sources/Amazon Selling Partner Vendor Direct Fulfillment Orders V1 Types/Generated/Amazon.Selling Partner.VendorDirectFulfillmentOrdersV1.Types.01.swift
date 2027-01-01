public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrdersResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderList?
        public var errors: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Error]?

        public init(payload: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderList? = nil, errors: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
