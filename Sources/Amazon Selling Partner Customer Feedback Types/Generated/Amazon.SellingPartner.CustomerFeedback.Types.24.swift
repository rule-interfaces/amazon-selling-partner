import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewSubtopic: Hashable, Sendable, JSON.Coded {
        public var subtopic: String
        public var metrics: Amazon.SellingPartner.CustomerFeedback.ItemReviewSubtopicMetrics
        @Named("reviewSnippets")
        public var reviewSnippets: [String]?

        public init(subtopic: String, metrics: Amazon.SellingPartner.CustomerFeedback.ItemReviewSubtopicMetrics, reviewSnippets: [String]? = nil) {
            self.subtopic = subtopic
            self.metrics = metrics
            self.reviewSnippets = reviewSnippets
        }
    }
}
