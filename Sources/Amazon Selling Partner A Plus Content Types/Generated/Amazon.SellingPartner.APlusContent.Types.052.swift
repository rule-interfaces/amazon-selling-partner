import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumComparisonScrollerModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent
        @Named("comparisonProducts")
        public var comparisonProducts: [Amazon.SellingPartner.APlusContent.ComparisonProducts]
        @Named("comparisonRows")
        public var comparisonRows: [Amazon.SellingPartner.APlusContent.ComparisonMetrics]
        @Named("showATC")
        public var showAtc: Bool?
        @Named("showPrices")
        public var showPrices: Bool?
        @Named("showReviews")
        public var showReviews: Bool?

        public init(
            headline: Amazon.SellingPartner.APlusContent.TextComponent,
            comparisonProducts: [Amazon.SellingPartner.APlusContent.ComparisonProducts],
            comparisonRows: [Amazon.SellingPartner.APlusContent.ComparisonMetrics],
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
