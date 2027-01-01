public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelShipmentResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.`Selling Partner`.Shipping.Error]?

        public init(errors: [Amazon.`Selling Partner`.Shipping.Error]? = nil) {
            self.errors = errors
        }
    }
}
