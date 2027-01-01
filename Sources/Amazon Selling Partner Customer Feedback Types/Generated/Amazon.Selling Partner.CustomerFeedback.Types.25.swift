import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewTrendPoint: Hashable, Sendable, JSON.Coded {
        @Named("dateRange")
        public var dateRange: Amazon.`Selling Partner`.CustomerFeedback.DateRange
        @Named("asinMetrics")
        public var asinMetrics: Amazon.`Selling Partner`.CustomerFeedback.ReviewTrendMetrics
        @Named("parentAsinMetrics")
        public var parentAsinMetrics: Amazon.`Selling Partner`.CustomerFeedback.ReviewTrendMetrics?
        @Named("browseNodeMetrics")
        public var browseNodeMetrics: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeTrendMetrics?

        public init(
            dateRange: Amazon.`Selling Partner`.CustomerFeedback.DateRange,
            asinMetrics: Amazon.`Selling Partner`.CustomerFeedback.ReviewTrendMetrics,
            parentAsinMetrics: Amazon.`Selling Partner`.CustomerFeedback.ReviewTrendMetrics? = nil,
            browseNodeMetrics: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeTrendMetrics? = nil
        ) {
            self.dateRange = dateRange
            self.asinMetrics = asinMetrics
            self.parentAsinMetrics = parentAsinMetrics
            self.browseNodeMetrics = browseNodeMetrics
        }
    }
}
