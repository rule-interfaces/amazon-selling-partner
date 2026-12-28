import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumThreeColumnComparisonModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent
        @Named("comparisonProducts")
        public var comparisonProducts: [Amazon.SellingPartner.APlusContent.ThreeColumnComparisonProduct]
        @Named("comparisonRows")
        public var comparisonRows: [Amazon.SellingPartner.APlusContent.ThreeColumnComparisonRow]

        public init(
            headline: Amazon.SellingPartner.APlusContent.TextComponent,
            comparisonProducts: [Amazon.SellingPartner.APlusContent.ThreeColumnComparisonProduct],
            comparisonRows: [Amazon.SellingPartner.APlusContent.ThreeColumnComparisonRow]
        ) {
            self.headline = headline
            self.comparisonProducts = comparisonProducts
            self.comparisonRows = comparisonRows
        }
    }
}
