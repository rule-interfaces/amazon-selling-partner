import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewTopicMetrics: Hashable, Sendable, JSON.Coded {
        @Named("numberOfMentions")
        public var numberOfMentions: Int64?
        @Named("occurrencePercentage")
        public var occurrencePercentage: Double?
        @Named("starRatingImpact")
        public var starRatingImpact: Double?

        public init(numberOfMentions: Int64? = nil, occurrencePercentage: Double? = nil, starRatingImpact: Double? = nil) {
            self.numberOfMentions = numberOfMentions
            self.occurrencePercentage = occurrencePercentage
            self.starRatingImpact = starRatingImpact
        }
    }
}
