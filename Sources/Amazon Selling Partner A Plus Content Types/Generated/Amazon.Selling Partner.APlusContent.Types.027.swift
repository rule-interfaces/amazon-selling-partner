import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardComparisonTableModule: Hashable, Sendable, JSON.Coded {
        @Named("productColumns")
        public var productColumns: [Amazon.`Selling Partner`.APlusContent.StandardComparisonProductBlock]?
        @Named("metricRowLabels")
        public var metricRowLabels: [Amazon.`Selling Partner`.APlusContent.PlainTextItem]?

        public init(productColumns: [Amazon.`Selling Partner`.APlusContent.StandardComparisonProductBlock]? = nil, metricRowLabels: [Amazon.`Selling Partner`.APlusContent.PlainTextItem]? = nil) {
            self.productColumns = productColumns
            self.metricRowLabels = metricRowLabels
        }
    }
}
