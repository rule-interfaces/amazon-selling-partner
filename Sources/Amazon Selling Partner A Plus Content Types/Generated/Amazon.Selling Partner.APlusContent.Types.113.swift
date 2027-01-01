import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComparisonFields: Hashable, Sendable, JSON.Coded {
        @Named("comparisonField")
        public var comparisonField: Amazon.`Selling Partner`.APlusContent.PlainTextItem

        public init(comparisonField: Amazon.`Selling Partner`.APlusContent.PlainTextItem) {
            self.comparisonField = comparisonField
        }
    }
}
