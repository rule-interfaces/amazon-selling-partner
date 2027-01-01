import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeStarRatingImpact: Hashable, Sendable, JSON.Coded {
        @Named("allProducts")
        public var allProducts: Double

        public init(allProducts: Double) {
            self.allProducts = allProducts
        }
    }
}
