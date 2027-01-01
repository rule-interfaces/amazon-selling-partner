import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewTopic: Hashable, Sendable, JSON.Coded {
        public var topic: String
        @Named("asinMetrics")
        public var asinMetrics: Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTopicMetrics
        @Named("parentAsinMetrics")
        public var parentAsinMetrics: Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTopicMetrics?
        @Named("browseNodeMetrics")
        public var browseNodeMetrics: Amazon.`Selling Partner`.CustomerFeedback.ItemReviewBrowseNodeMetrics?
        @Named("childAsinMetrics")
        public var childAsinMetrics: Amazon.`Selling Partner`.CustomerFeedback.ChildAsinMetrics?
        @Named("reviewSnippets")
        public var reviewSnippets: [String]?
        public var subtopics: [Amazon.`Selling Partner`.CustomerFeedback.ItemReviewSubtopic]?

        public init(
            topic: String,
            asinMetrics: Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTopicMetrics,
            parentAsinMetrics: Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTopicMetrics? = nil,
            browseNodeMetrics: Amazon.`Selling Partner`.CustomerFeedback.ItemReviewBrowseNodeMetrics? = nil,
            childAsinMetrics: Amazon.`Selling Partner`.CustomerFeedback.ChildAsinMetrics? = nil,
            reviewSnippets: [String]? = nil,
            subtopics: [Amazon.`Selling Partner`.CustomerFeedback.ItemReviewSubtopic]? = nil
        ) {
            self.topic = topic
            self.asinMetrics = asinMetrics
            self.parentAsinMetrics = parentAsinMetrics
            self.browseNodeMetrics = browseNodeMetrics
            self.childAsinMetrics = childAsinMetrics
            self.reviewSnippets = reviewSnippets
            self.subtopics = subtopics
        }
    }
}
