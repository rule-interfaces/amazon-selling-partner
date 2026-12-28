import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReturnTrendPoint: Hashable, Sendable, JSON.Coded {
        @Named("dateRange")
        public var dateRange: Amazon.SellingPartner.CustomerFeedback.DateRange
        @Named("browseNodeMetrics")
        public var browseNodeMetrics: Amazon.SellingPartner.CustomerFeedback.BrowseNodeTrendMetrics

        public init(dateRange: Amazon.SellingPartner.CustomerFeedback.DateRange, browseNodeMetrics: Amazon.SellingPartner.CustomerFeedback.BrowseNodeTrendMetrics) {
            self.dateRange = dateRange
            self.browseNodeMetrics = browseNodeMetrics
        }
    }
}
