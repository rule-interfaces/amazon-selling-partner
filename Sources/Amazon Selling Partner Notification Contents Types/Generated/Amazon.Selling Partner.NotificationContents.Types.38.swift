import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingHealthPayload: Hashable, Sendable, JSON.Coded {
        @Named("sellerId")
        public var sellerId: String
        @Named("issueType")
        public var issueType: String
        @Named("offerChangeTrigger")
        public var offerChangeTrigger: Amazon.`Selling Partner`.NotificationContents.PricingHealthOfferChangeTrigger
        @Named("merchantOffer")
        public var merchantOffer: Amazon.`Selling Partner`.NotificationContents.PricingHealthMerchantOffer
        public var summary: Amazon.`Selling Partner`.NotificationContents.PricingHealthSummary

        public init(
            sellerId: String,
            issueType: String,
            offerChangeTrigger: Amazon.`Selling Partner`.NotificationContents.PricingHealthOfferChangeTrigger,
            merchantOffer: Amazon.`Selling Partner`.NotificationContents.PricingHealthMerchantOffer,
            summary: Amazon.`Selling Partner`.NotificationContents.PricingHealthSummary
        ) {
            self.sellerId = sellerId
            self.issueType = issueType
            self.offerChangeTrigger = offerChangeTrigger
            self.merchantOffer = merchantOffer
            self.summary = summary
        }
    }
}
