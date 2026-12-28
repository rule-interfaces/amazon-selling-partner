import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeAllStarRatingImpact: Hashable, Sendable, JSON.Coded {
        @Named("topTwentyFivePercentProducts")
        public var topTwentyFivePercentProducts: Double
        @Named("allProducts")
        public var allProducts: Double

        public init(topTwentyFivePercentProducts: Double, allProducts: Double) {
            self.topTwentyFivePercentProducts = topTwentyFivePercentProducts
            self.allProducts = allProducts
        }
    }
}
