import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewTrend: Hashable, Sendable, JSON.Coded {
        public var topic: String
        @Named("trendMetrics")
        public var trendMetrics: [Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTrendPoint]

        public init(topic: String, trendMetrics: [Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTrendPoint]) {
            self.topic = topic
            self.trendMetrics = trendMetrics
        }
    }
}
