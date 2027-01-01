public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseShipmentResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.Shipping.PurchaseShipmentResult?
        public var errors: [Amazon.`Selling Partner`.Shipping.Error]?

        public init(payload: Amazon.`Selling Partner`.Shipping.PurchaseShipmentResult? = nil, errors: [Amazon.`Selling Partner`.Shipping.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
