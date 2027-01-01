import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerFeedbackType: Hashable, Sendable, JSON.Coded {
        @Named("FeedbackCount")
        public var feedbackCount: Int64
        @Named("SellerPositiveFeedbackRating")
        public var sellerPositiveFeedbackRating: Double?

        public init(feedbackCount: Int64, sellerPositiveFeedbackRating: Double? = nil) {
            self.feedbackCount = feedbackCount
            self.sellerPositiveFeedbackRating = sellerPositiveFeedbackRating
        }
    }
}
