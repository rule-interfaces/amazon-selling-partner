import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewTopics: Hashable, Sendable, JSON.Coded {
        @Named("positiveTopics")
        public var positiveTopics: [Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTopic]?
        @Named("negativeTopics")
        public var negativeTopics: [Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTopic]?

        public init(positiveTopics: [Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTopic]? = nil, negativeTopics: [Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTopic]? = nil) {
            self.positiveTopics = positiveTopics
            self.negativeTopics = negativeTopics
        }
    }
}
