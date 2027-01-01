import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComparisonProducts: Hashable, Sendable, JSON.Coded {
        @Named("comparisonProduct")
        public var comparisonProduct: Amazon.`Selling Partner`.APlusContent.ComparisonProduct

        public init(comparisonProduct: Amazon.`Selling Partner`.APlusContent.ComparisonProduct) {
            self.comparisonProduct = comparisonProduct
        }
    }
}
