public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSellingPartnerMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var metrics: [Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsResponseMetric]?

        public init(metrics: [Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsResponseMetric]? = nil) {
            self.metrics = metrics
        }
    }
}
