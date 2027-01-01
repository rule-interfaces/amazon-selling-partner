import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewSubtopic: Hashable, Sendable, JSON.Coded {
        public var subtopic: String
        public var metrics: Amazon.`Selling Partner`.CustomerFeedback.ItemReviewSubtopicMetrics
        @Named("reviewSnippets")
        public var reviewSnippets: [String]?

        public init(subtopic: String, metrics: Amazon.`Selling Partner`.CustomerFeedback.ItemReviewSubtopicMetrics, reviewSnippets: [String]? = nil) {
            self.subtopic = subtopic
            self.metrics = metrics
            self.reviewSnippets = reviewSnippets
        }
    }
}
