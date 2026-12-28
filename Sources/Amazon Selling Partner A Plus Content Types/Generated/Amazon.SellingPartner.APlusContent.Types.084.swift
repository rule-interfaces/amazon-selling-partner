import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComparisonProducts: Hashable, Sendable, JSON.Coded {
        @Named("comparisonProduct")
        public var comparisonProduct: Amazon.SellingPartner.APlusContent.ComparisonProduct

        public init(comparisonProduct: Amazon.SellingPartner.APlusContent.ComparisonProduct) {
            self.comparisonProduct = comparisonProduct
        }
    }
}
