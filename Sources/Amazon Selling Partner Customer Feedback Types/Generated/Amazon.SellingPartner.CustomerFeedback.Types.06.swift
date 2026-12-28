import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReturnTopicsResponse: Hashable, Sendable, JSON.Coded {
        @Named("browseNodeId")
        public var browseNodeId: String
        @Named("displayName")
        public var displayName: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("countryCode")
        public var countryCode: String
        @Named("dateRange")
        public var dateRange: Amazon.SellingPartner.CustomerFeedback.DateRange
        public var topics: [Amazon.SellingPartner.CustomerFeedback.BrowseNodeReturnTopics]

        public init(
            browseNodeId: String,
            displayName: String,
            marketplaceId: String,
            countryCode: String,
            dateRange: Amazon.SellingPartner.CustomerFeedback.DateRange,
            topics: [Amazon.SellingPartner.CustomerFeedback.BrowseNodeReturnTopics]
        ) {
            self.browseNodeId = browseNodeId
            self.displayName = displayName
            self.marketplaceId = marketplaceId
            self.countryCode = countryCode
            self.dateRange = dateRange
            self.topics = topics
        }
    }
}
