import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReviewTrends: Hashable, Sendable, JSON.Coded {
        @Named("positiveTopics")
        public var positiveTopics: [Amazon.SellingPartner.CustomerFeedback.BrowseNodeReviewTrend]?
        @Named("negativeTopics")
        public var negativeTopics: [Amazon.SellingPartner.CustomerFeedback.BrowseNodeReviewTrend]?

        public init(positiveTopics: [Amazon.SellingPartner.CustomerFeedback.BrowseNodeReviewTrend]? = nil, negativeTopics: [Amazon.SellingPartner.CustomerFeedback.BrowseNodeReviewTrend]? = nil) {
            self.positiveTopics = positiveTopics
            self.negativeTopics = negativeTopics
        }
    }
}
