import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReviewTopic: Hashable, Sendable, JSON.Coded {
        public var topic: String
        @Named("browseNodeMetrics")
        public var browseNodeMetrics: Amazon.SellingPartner.CustomerFeedback.BrowseNodeReviewTopicMetrics
        @Named("reviewSnippets")
        public var reviewSnippets: [String]?
        public var subtopics: [Amazon.SellingPartner.CustomerFeedback.BrowseNodeSubtopic]?

        public init(
            topic: String,
            browseNodeMetrics: Amazon.SellingPartner.CustomerFeedback.BrowseNodeReviewTopicMetrics,
            reviewSnippets: [String]? = nil,
            subtopics: [Amazon.SellingPartner.CustomerFeedback.BrowseNodeSubtopic]? = nil
        ) {
            self.topic = topic
            self.browseNodeMetrics = browseNodeMetrics
            self.reviewSnippets = reviewSnippets
            self.subtopics = subtopics
        }
    }
}
