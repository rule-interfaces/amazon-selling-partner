import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReviewTopics: Hashable, Sendable, JSON.Coded {
        @Named("positiveTopics")
        public var positiveTopics: [Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTopic]?
        @Named("negativeTopics")
        public var negativeTopics: [Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTopic]?

        public init(
            positiveTopics: [Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTopic]? = nil,
            negativeTopics: [Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTopic]? = nil
        ) {
            self.positiveTopics = positiveTopics
            self.negativeTopics = negativeTopics
        }
    }
}
