import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewTopic: Hashable, Sendable, JSON.Coded {
        public var topic: String
        @Named("asinMetrics")
        public var asinMetrics: Amazon.SellingPartner.CustomerFeedback.ItemReviewTopicMetrics
        @Named("parentAsinMetrics")
        public var parentAsinMetrics: Amazon.SellingPartner.CustomerFeedback.ItemReviewTopicMetrics?
        @Named("browseNodeMetrics")
        public var browseNodeMetrics: Amazon.SellingPartner.CustomerFeedback.ItemReviewBrowseNodeMetrics?
        @Named("childAsinMetrics")
        public var childAsinMetrics: Amazon.SellingPartner.CustomerFeedback.ChildAsinMetrics?
        @Named("reviewSnippets")
        public var reviewSnippets: [String]?
        public var subtopics: [Amazon.SellingPartner.CustomerFeedback.ItemReviewSubtopic]?

        public init(
            topic: String,
            asinMetrics: Amazon.SellingPartner.CustomerFeedback.ItemReviewTopicMetrics,
            parentAsinMetrics: Amazon.SellingPartner.CustomerFeedback.ItemReviewTopicMetrics? = nil,
            browseNodeMetrics: Amazon.SellingPartner.CustomerFeedback.ItemReviewBrowseNodeMetrics? = nil,
            childAsinMetrics: Amazon.SellingPartner.CustomerFeedback.ChildAsinMetrics? = nil,
            reviewSnippets: [String]? = nil,
            subtopics: [Amazon.SellingPartner.CustomerFeedback.ItemReviewSubtopic]? = nil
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
