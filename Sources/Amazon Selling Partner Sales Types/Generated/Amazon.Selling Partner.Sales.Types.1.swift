public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Sales {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrderMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: [Amazon.`Selling Partner`.Sales.OrderMetricsInterval]?
        public var errors: [Amazon.`Selling Partner`.Sales.Error]?

        public init(payload: [Amazon.`Selling Partner`.Sales.OrderMetricsInterval]? = nil, errors: [Amazon.`Selling Partner`.Sales.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
