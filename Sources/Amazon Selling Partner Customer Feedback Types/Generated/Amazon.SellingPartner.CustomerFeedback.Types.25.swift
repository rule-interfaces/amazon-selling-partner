import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewTrendPoint: Hashable, Sendable, JSON.Coded {
        @Named("dateRange")
        public var dateRange: Amazon.SellingPartner.CustomerFeedback.DateRange
        @Named("asinMetrics")
        public var asinMetrics: Amazon.SellingPartner.CustomerFeedback.ReviewTrendMetrics
        @Named("parentAsinMetrics")
        public var parentAsinMetrics: Amazon.SellingPartner.CustomerFeedback.ReviewTrendMetrics?
        @Named("browseNodeMetrics")
        public var browseNodeMetrics: Amazon.SellingPartner.CustomerFeedback.BrowseNodeTrendMetrics?

        public init(
            dateRange: Amazon.SellingPartner.CustomerFeedback.DateRange,
            asinMetrics: Amazon.SellingPartner.CustomerFeedback.ReviewTrendMetrics,
            parentAsinMetrics: Amazon.SellingPartner.CustomerFeedback.ReviewTrendMetrics? = nil,
            browseNodeMetrics: Amazon.SellingPartner.CustomerFeedback.BrowseNodeTrendMetrics? = nil
        ) {
            self.dateRange = dateRange
            self.asinMetrics = asinMetrics
            self.parentAsinMetrics = parentAsinMetrics
            self.browseNodeMetrics = browseNodeMetrics
        }
    }
}
