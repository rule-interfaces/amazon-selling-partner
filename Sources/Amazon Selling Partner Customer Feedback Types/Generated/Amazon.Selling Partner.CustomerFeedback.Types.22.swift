import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewBrowseNodeMetrics: Hashable, Sendable, JSON.Coded {
        @Named("occurrencePercentage")
        public var occurrencePercentage: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeOccurrence?
        @Named("starRatingImpact")
        public var starRatingImpact: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeStarRatingImpact?

        public init(
            occurrencePercentage: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeOccurrence? = nil,
            starRatingImpact: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeStarRatingImpact? = nil
        ) {
            self.occurrencePercentage = occurrencePercentage
            self.starRatingImpact = starRatingImpact
        }
    }
}
