import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumThreeColumnComparisonModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent
        @Named("comparisonProducts")
        public var comparisonProducts: [Amazon.`Selling Partner`.APlusContent.ThreeColumnComparisonProduct]
        @Named("comparisonRows")
        public var comparisonRows: [Amazon.`Selling Partner`.APlusContent.ThreeColumnComparisonRow]

        public init(
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent,
            comparisonProducts: [Amazon.`Selling Partner`.APlusContent.ThreeColumnComparisonProduct],
            comparisonRows: [Amazon.`Selling Partner`.APlusContent.ThreeColumnComparisonRow]
        ) {
            self.headline = headline
            self.comparisonProducts = comparisonProducts
            self.comparisonRows = comparisonRows
        }
    }
}
