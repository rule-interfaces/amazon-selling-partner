import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumComparisonScrollerModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent
        @Named("comparisonProducts")
        public var comparisonProducts: [Amazon.`Selling Partner`.APlusContent.ComparisonProducts]
        @Named("comparisonRows")
        public var comparisonRows: [Amazon.`Selling Partner`.APlusContent.ComparisonMetrics]
        @Named("showATC")
        public var showAtc: Bool?
        @Named("showPrices")
        public var showPrices: Bool?
        @Named("showReviews")
        public var showReviews: Bool?

        public init(
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent,
            comparisonProducts: [Amazon.`Selling Partner`.APlusContent.ComparisonProducts],
            comparisonRows: [Amazon.`Selling Partner`.APlusContent.ComparisonMetrics],
            showAtc: Bool? = nil,
            showPrices: Bool? = nil,
            showReviews: Bool? = nil
        ) {
            self.headline = headline
            self.comparisonProducts = comparisonProducts
            self.comparisonRows = comparisonRows
            self.showAtc = showAtc
            self.showPrices = showPrices
            self.showReviews = showReviews
        }
    }
}
