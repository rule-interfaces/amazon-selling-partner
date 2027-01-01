import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReviewTopicMetrics: Hashable, Sendable, JSON.Coded {
        @Named("occurrencePercentage")
        public var occurrencePercentage: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeAllOccurrence?
        @Named("starRatingImpact")
        public var starRatingImpact: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeAllStarRatingImpact?

        public init(
            occurrencePercentage: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeAllOccurrence? = nil,
            starRatingImpact: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeAllStarRatingImpact? = nil
        ) {
            self.occurrencePercentage = occurrencePercentage
            self.starRatingImpact = starRatingImpact
        }
    }
}
