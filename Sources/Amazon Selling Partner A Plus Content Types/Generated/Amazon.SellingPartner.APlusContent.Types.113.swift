import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComparisonFields: Hashable, Sendable, JSON.Coded {
        @Named("comparisonField")
        public var comparisonField: Amazon.SellingPartner.APlusContent.PlainTextItem

        public init(comparisonField: Amazon.SellingPartner.APlusContent.PlainTextItem) {
            self.comparisonField = comparisonField
        }
    }
}
