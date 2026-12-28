public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSellingPartnerMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var metrics: [Amazon.SellingPartner.Replenishment.GetSellingPartnerMetricsResponseMetric]?

        public init(metrics: [Amazon.SellingPartner.Replenishment.GetSellingPartnerMetricsResponseMetric]? = nil) {
            self.metrics = metrics
        }
    }
}
