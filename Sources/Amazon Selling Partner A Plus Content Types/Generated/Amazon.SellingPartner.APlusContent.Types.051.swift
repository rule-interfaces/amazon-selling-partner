import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumComparisonCarouselModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent
        @Named("comparisonProducts")
        public var comparisonProducts: [Amazon.SellingPartner.APlusContent.ComparisonProducts]
        @Named("comparisonMetrics")
        public var comparisonMetrics: [Amazon.SellingPartner.APlusContent.ComparisonMetrics]

        public init(
            headline: Amazon.SellingPartner.APlusContent.TextComponent,
            comparisonProducts: [Amazon.SellingPartner.APlusContent.ComparisonProducts],
            comparisonMetrics: [Amazon.SellingPartner.APlusContent.ComparisonMetrics]
        ) {
            self.headline = headline
            self.comparisonProducts = comparisonProducts
            self.comparisonMetrics = comparisonMetrics
        }
    }
}
