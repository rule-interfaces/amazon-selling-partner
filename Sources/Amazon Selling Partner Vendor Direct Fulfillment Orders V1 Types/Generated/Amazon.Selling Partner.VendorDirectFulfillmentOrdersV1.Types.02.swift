public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrderResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Order?
        public var errors: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Error]?

        @inline(never)
        public init(payload: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Order? = nil, errors: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
