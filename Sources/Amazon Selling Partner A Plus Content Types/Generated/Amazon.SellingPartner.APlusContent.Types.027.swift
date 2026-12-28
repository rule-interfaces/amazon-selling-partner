import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardComparisonTableModule: Hashable, Sendable, JSON.Coded {
        @Named("productColumns")
        public var productColumns: [Amazon.SellingPartner.APlusContent.StandardComparisonProductBlock]?
        @Named("metricRowLabels")
        public var metricRowLabels: [Amazon.SellingPartner.APlusContent.PlainTextItem]?

        public init(productColumns: [Amazon.SellingPartner.APlusContent.StandardComparisonProductBlock]? = nil, metricRowLabels: [Amazon.SellingPartner.APlusContent.PlainTextItem]? = nil) {
            self.productColumns = productColumns
            self.metricRowLabels = metricRowLabels
        }
    }
}
