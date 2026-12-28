import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReturnTopics: Hashable, Sendable, JSON.Coded {
        public var topic: String
        @Named("browseNodeMetrics")
        public var browseNodeMetrics: Amazon.SellingPartner.CustomerFeedback.BrowseNodeTrendMetrics

        public init(topic: String, browseNodeMetrics: Amazon.SellingPartner.CustomerFeedback.BrowseNodeTrendMetrics) {
            self.topic = topic
            self.browseNodeMetrics = browseNodeMetrics
        }
    }
}
