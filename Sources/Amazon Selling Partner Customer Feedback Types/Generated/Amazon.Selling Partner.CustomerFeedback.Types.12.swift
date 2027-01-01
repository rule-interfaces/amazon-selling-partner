import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReviewTrends: Hashable, Sendable, JSON.Coded {
        @Named("positiveTopics")
        public var positiveTopics: [Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTrend]?
        @Named("negativeTopics")
        public var negativeTopics: [Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTrend]?

        public init(
            positiveTopics: [Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTrend]? = nil,
            negativeTopics: [Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTrend]? = nil
        ) {
            self.positiveTopics = positiveTopics
            self.negativeTopics = negativeTopics
        }
    }
}
