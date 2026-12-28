import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewBrowseNodeMetrics: Hashable, Sendable, JSON.Coded {
        @Named("occurrencePercentage")
        public var occurrencePercentage: Amazon.SellingPartner.CustomerFeedback.BrowseNodeOccurrence?
        @Named("starRatingImpact")
        public var starRatingImpact: Amazon.SellingPartner.CustomerFeedback.BrowseNodeStarRatingImpact?

        public init(
            occurrencePercentage: Amazon.SellingPartner.CustomerFeedback.BrowseNodeOccurrence? = nil,
            starRatingImpact: Amazon.SellingPartner.CustomerFeedback.BrowseNodeStarRatingImpact? = nil
        ) {
            self.occurrencePercentage = occurrencePercentage
            self.starRatingImpact = starRatingImpact
        }
    }
}
