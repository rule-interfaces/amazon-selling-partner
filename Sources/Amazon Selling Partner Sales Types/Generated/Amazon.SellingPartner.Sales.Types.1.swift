public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Sales {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrderMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: [Amazon.SellingPartner.Sales.OrderMetricsInterval]?
        public var errors: [Amazon.SellingPartner.Sales.Error]?

        public init(payload: [Amazon.SellingPartner.Sales.OrderMetricsInterval]? = nil, errors: [Amazon.SellingPartner.Sales.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
