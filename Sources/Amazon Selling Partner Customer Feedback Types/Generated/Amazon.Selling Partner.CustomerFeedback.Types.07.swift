import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReturnTrendsResponse: Hashable, Sendable, JSON.Coded {
        @Named("browseNodeId")
        public var browseNodeId: String
        @Named("displayName")
        public var displayName: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("countryCode")
        public var countryCode: String
        @Named("dateRange")
        public var dateRange: Amazon.`Selling Partner`.CustomerFeedback.DateRange
        @Named("returnTrends")
        public var returnTrends: [Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReturnTrend]

        public init(
            browseNodeId: String,
            displayName: String,
            marketplaceId: String,
            countryCode: String,
            dateRange: Amazon.`Selling Partner`.CustomerFeedback.DateRange,
            returnTrends: [Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReturnTrend]
        ) {
            self.browseNodeId = browseNodeId
            self.displayName = displayName
            self.marketplaceId = marketplaceId
            self.countryCode = countryCode
            self.dateRange = dateRange
            self.returnTrends = returnTrends
        }
    }
}
