import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewSubtopicMetrics: Hashable, Sendable, JSON.Coded {
        @Named("numberOfMentions")
        public var numberOfMentions: Int64
        @Named("occurrencePercentage")
        public var occurrencePercentage: Double

        public init(numberOfMentions: Int64, occurrencePercentage: Double) {
            self.numberOfMentions = numberOfMentions
            self.occurrencePercentage = occurrencePercentage
        }
    }
}
