import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReviewTrendsResponse: Hashable, Sendable, JSON.Coded {
        public var asin: String
        @Named("itemName")
        public var itemName: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("countryCode")
        public var countryCode: String
        @Named("dateRange")
        public var dateRange: Amazon.SellingPartner.CustomerFeedback.DateRange
        @Named("reviewTrends")
        public var reviewTrends: Amazon.SellingPartner.CustomerFeedback.ItemReviewTrends

        public init(
            asin: String,
            itemName: String,
            marketplaceId: String,
            countryCode: String,
            dateRange: Amazon.SellingPartner.CustomerFeedback.DateRange,
            reviewTrends: Amazon.SellingPartner.CustomerFeedback.ItemReviewTrends
        ) {
            self.asin = asin
            self.itemName = itemName
            self.marketplaceId = marketplaceId
            self.countryCode = countryCode
            self.dateRange = dateRange
            self.reviewTrends = reviewTrends
        }
    }
}
