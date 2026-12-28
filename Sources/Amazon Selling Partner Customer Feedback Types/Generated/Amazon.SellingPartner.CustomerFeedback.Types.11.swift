import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReviewTopics: Hashable, Sendable, JSON.Coded {
        @Named("positiveTopics")
        public var positiveTopics: [Amazon.SellingPartner.CustomerFeedback.BrowseNodeReviewTopic]?
        @Named("negativeTopics")
        public var negativeTopics: [Amazon.SellingPartner.CustomerFeedback.BrowseNodeReviewTopic]?

        public init(positiveTopics: [Amazon.SellingPartner.CustomerFeedback.BrowseNodeReviewTopic]? = nil, negativeTopics: [Amazon.SellingPartner.CustomerFeedback.BrowseNodeReviewTopic]? = nil) {
            self.positiveTopics = positiveTopics
            self.negativeTopics = negativeTopics
        }
    }
}
