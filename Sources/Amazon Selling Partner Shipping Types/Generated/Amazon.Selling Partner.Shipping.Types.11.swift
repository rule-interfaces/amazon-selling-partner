public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRatesResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.Shipping.GetRatesResult?
        public var errors: [Amazon.`Selling Partner`.Shipping.Error]?

        public init(payload: Amazon.`Selling Partner`.Shipping.GetRatesResult? = nil, errors: [Amazon.`Selling Partner`.Shipping.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
