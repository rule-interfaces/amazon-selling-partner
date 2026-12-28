import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewTrends: Hashable, Sendable, JSON.Coded {
        @Named("positiveTopics")
        public var positiveTopics: [Amazon.SellingPartner.CustomerFeedback.ItemReviewTrend]?
        @Named("negativeTopics")
        public var negativeTopics: [Amazon.SellingPartner.CustomerFeedback.ItemReviewTrend]?

        public init(positiveTopics: [Amazon.SellingPartner.CustomerFeedback.ItemReviewTrend]? = nil, negativeTopics: [Amazon.SellingPartner.CustomerFeedback.ItemReviewTrend]? = nil) {
            self.positiveTopics = positiveTopics
            self.negativeTopics = negativeTopics
        }
    }
}
