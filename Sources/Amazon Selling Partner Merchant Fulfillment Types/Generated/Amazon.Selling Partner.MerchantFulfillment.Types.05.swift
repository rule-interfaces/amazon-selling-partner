public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelShipmentResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.MerchantFulfillment.Shipment?
        public var errors: [Amazon.`Selling Partner`.MerchantFulfillment.Error]?

        @inline(never)
        public init(payload: Amazon.`Selling Partner`.MerchantFulfillment.Shipment? = nil, errors: [Amazon.`Selling Partner`.MerchantFulfillment.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
