import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewTopicsResponse: Hashable, Sendable, JSON.Coded {
        public var asin: String
        @Named("itemName")
        public var itemName: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("countryCode")
        public var countryCode: String
        @Named("dateRange")
        public var dateRange: Amazon.`Selling Partner`.CustomerFeedback.DateRange
        public var topics: Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTopics

        public init(
            asin: String,
            itemName: String,
            marketplaceId: String,
            countryCode: String,
            dateRange: Amazon.`Selling Partner`.CustomerFeedback.DateRange,
            topics: Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTopics
        ) {
            self.asin = asin
            self.itemName = itemName
            self.marketplaceId = marketplaceId
            self.countryCode = countryCode
            self.dateRange = dateRange
            self.topics = topics
        }
    }
}
