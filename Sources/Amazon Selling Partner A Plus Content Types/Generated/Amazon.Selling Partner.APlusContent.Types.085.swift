import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComparisonMetrics: Hashable, Sendable, JSON.Coded {
        @Named("comparisonRow")
        public var comparisonRow: Amazon.`Selling Partner`.APlusContent.ComparisonRow

        public init(comparisonRow: Amazon.`Selling Partner`.APlusContent.ComparisonRow) {
            self.comparisonRow = comparisonRow
        }
    }
}
