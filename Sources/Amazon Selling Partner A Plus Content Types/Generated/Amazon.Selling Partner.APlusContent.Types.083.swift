import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeColumnComparisonRow: Hashable, Sendable, JSON.Coded {
        public var position: Int64?
        @Named("metricValues")
        public var metricValues: [Amazon.`Selling Partner`.APlusContent.MetricValueItem]?

        public init(position: Int64? = nil, metricValues: [Amazon.`Selling Partner`.APlusContent.MetricValueItem]? = nil) {
            self.position = position
            self.metricValues = metricValues
        }
    }
}
