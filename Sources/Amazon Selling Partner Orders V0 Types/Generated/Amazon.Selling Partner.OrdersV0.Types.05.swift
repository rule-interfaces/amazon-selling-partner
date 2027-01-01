public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrderRegulatedInfoResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.OrdersV0.OrderRegulatedInfo?
        public var errors: [Amazon.`Selling Partner`.OrdersV0.Error]?

        public init(payload: Amazon.`Selling Partner`.OrdersV0.OrderRegulatedInfo? = nil, errors: [Amazon.`Selling Partner`.OrdersV0.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
