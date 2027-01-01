import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricValueItem: Hashable, Sendable, JSON.Coded {
        @Named("metricName")
        public var metricName: Amazon.`Selling Partner`.APlusContent.TextComponent?
        @Named("metricValue")
        public var metricValue: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(metricName: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil, metricValue: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil) {
            self.metricName = metricName
            self.metricValue = metricValue
        }
    }
}
