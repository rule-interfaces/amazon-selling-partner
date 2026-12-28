import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReviewTopicMetrics: Hashable, Sendable, JSON.Coded {
        @Named("occurrencePercentage")
        public var occurrencePercentage: Amazon.SellingPartner.CustomerFeedback.BrowseNodeAllOccurrence?
        @Named("starRatingImpact")
        public var starRatingImpact: Amazon.SellingPartner.CustomerFeedback.BrowseNodeAllStarRatingImpact?

        public init(
            occurrencePercentage: Amazon.SellingPartner.CustomerFeedback.BrowseNodeAllOccurrence? = nil,
            starRatingImpact: Amazon.SellingPartner.CustomerFeedback.BrowseNodeAllStarRatingImpact? = nil
        ) {
            self.occurrencePercentage = occurrencePercentage
            self.starRatingImpact = starRatingImpact
        }
    }
}
