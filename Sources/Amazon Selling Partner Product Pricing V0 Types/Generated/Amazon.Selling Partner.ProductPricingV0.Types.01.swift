public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPricingResponse: Hashable, Sendable, JSON.Coded {
        public var payload: [Amazon.`Selling Partner`.ProductPricingV0.Price]?
        public var errors: [Amazon.`Selling Partner`.ProductPricingV0.Error]?

        public init(payload: [Amazon.`Selling Partner`.ProductPricingV0.Price]? = nil, errors: [Amazon.`Selling Partner`.ProductPricingV0.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
