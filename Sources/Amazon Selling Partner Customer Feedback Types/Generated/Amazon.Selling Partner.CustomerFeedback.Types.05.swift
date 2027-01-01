import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReviewTrendsResponse: Hashable, Sendable, JSON.Coded {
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
        @Named("reviewTrends")
        public var reviewTrends: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTrends

        public init(
            browseNodeId: String,
            displayName: String,
            marketplaceId: String,
            countryCode: String,
            dateRange: Amazon.`Selling Partner`.CustomerFeedback.DateRange,
            reviewTrends: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTrends
        ) {
            self.browseNodeId = browseNodeId
            self.displayName = displayName
            self.marketplaceId = marketplaceId
            self.countryCode = countryCode
            self.dateRange = dateRange
            self.reviewTrends = reviewTrends
        }
    }
}
