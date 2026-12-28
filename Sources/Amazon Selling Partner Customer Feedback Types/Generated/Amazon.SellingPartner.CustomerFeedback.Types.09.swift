import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewTopics: Hashable, Sendable, JSON.Coded {
        @Named("positiveTopics")
        public var positiveTopics: [Amazon.SellingPartner.CustomerFeedback.ItemReviewTopic]?
        @Named("negativeTopics")
        public var negativeTopics: [Amazon.SellingPartner.CustomerFeedback.ItemReviewTopic]?

        public init(positiveTopics: [Amazon.SellingPartner.CustomerFeedback.ItemReviewTopic]? = nil, negativeTopics: [Amazon.SellingPartner.CustomerFeedback.ItemReviewTopic]? = nil) {
            self.positiveTopics = positiveTopics
            self.negativeTopics = negativeTopics
        }
    }
}
