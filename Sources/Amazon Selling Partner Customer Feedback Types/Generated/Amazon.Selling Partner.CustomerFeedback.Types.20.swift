import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReturnTrendPoint: Hashable, Sendable, JSON.Coded {
        @Named("dateRange")
        public var dateRange: Amazon.`Selling Partner`.CustomerFeedback.DateRange
        @Named("browseNodeMetrics")
        public var browseNodeMetrics: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeTrendMetrics

        public init(dateRange: Amazon.`Selling Partner`.CustomerFeedback.DateRange, browseNodeMetrics: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeTrendMetrics) {
            self.dateRange = dateRange
            self.browseNodeMetrics = browseNodeMetrics
        }
    }
}
