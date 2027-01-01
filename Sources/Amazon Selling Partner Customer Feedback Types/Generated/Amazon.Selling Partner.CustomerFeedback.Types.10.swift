import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewTrends: Hashable, Sendable, JSON.Coded {
        @Named("positiveTopics")
        public var positiveTopics: [Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTrend]?
        @Named("negativeTopics")
        public var negativeTopics: [Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTrend]?

        public init(positiveTopics: [Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTrend]? = nil, negativeTopics: [Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTrend]? = nil) {
            self.positiveTopics = positiveTopics
            self.negativeTopics = negativeTopics
        }
    }
}
