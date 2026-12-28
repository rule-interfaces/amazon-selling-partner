import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricValueItem: Hashable, Sendable, JSON.Coded {
        @Named("metricName")
        public var metricName: Amazon.SellingPartner.APlusContent.TextComponent?
        @Named("metricValue")
        public var metricValue: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(metricName: Amazon.SellingPartner.APlusContent.TextComponent? = nil, metricValue: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil) {
            self.metricName = metricName
            self.metricValue = metricValue
        }
    }
}
