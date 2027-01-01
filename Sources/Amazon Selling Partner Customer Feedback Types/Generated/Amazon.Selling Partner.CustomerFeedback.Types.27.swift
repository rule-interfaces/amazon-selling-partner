import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeSubtopic: Hashable, Sendable, JSON.Coded {
        public var subtopic: String
        public var metrics: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewSubtopicMetrics
        @Named("reviewSnippets")
        public var reviewSnippets: [String]?

        public init(subtopic: String, metrics: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewSubtopicMetrics, reviewSnippets: [String]? = nil) {
            self.subtopic = subtopic
            self.metrics = metrics
            self.reviewSnippets = reviewSnippets
        }
    }
}
