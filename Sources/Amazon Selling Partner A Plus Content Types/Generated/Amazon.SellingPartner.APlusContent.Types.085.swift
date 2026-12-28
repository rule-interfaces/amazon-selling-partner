import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComparisonMetrics: Hashable, Sendable, JSON.Coded {
        @Named("comparisonRow")
        public var comparisonRow: Amazon.SellingPartner.APlusContent.ComparisonRow

        public init(comparisonRow: Amazon.SellingPartner.APlusContent.ComparisonRow) {
            self.comparisonRow = comparisonRow
        }
    }
}
