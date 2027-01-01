public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetShipmentResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.Shipping.Shipment?
        public var errors: [Amazon.`Selling Partner`.Shipping.Error]?

        @inline(never)
        public init(payload: Amazon.`Selling Partner`.Shipping.Shipment? = nil, errors: [Amazon.`Selling Partner`.Shipping.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
