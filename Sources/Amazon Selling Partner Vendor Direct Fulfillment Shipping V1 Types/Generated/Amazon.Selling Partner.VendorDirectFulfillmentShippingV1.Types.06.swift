public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitShipmentConfirmationsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.TransactionReference?
        public var errors: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Error]?

        public init(
            payload: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.TransactionReference? = nil,
            errors: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Error]? = nil
        ) {
            self.payload = payload
            self.errors = errors
        }
    }
}
