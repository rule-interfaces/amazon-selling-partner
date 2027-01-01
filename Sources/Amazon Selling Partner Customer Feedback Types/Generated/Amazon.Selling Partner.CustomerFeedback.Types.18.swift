import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReviewTrend: Hashable, Sendable, JSON.Coded {
        public var topic: String
        @Named("trendMetrics")
        public var trendMetrics: [Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTrendPoint]

        public init(topic: String, trendMetrics: [Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTrendPoint]) {
            self.topic = topic
            self.trendMetrics = trendMetrics
        }
    }
}
