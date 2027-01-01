public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetShippingLabelListResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShippingLabelList?
        public var errors: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Error]?

        public init(payload: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShippingLabelList? = nil, errors: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
