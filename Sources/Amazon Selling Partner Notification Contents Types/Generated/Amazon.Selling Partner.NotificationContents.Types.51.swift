import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingHealthOfferChangeTrigger: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var asin: String
        @Named("itemCondition")
        public var itemCondition: String
        @Named("timeOfOfferChange")
        public var timeOfOfferChange: String

        public init(marketplaceId: String, asin: String, itemCondition: String, timeOfOfferChange: String) {
            self.marketplaceId = marketplaceId
            self.asin = asin
            self.itemCondition = itemCondition
            self.timeOfOfferChange = timeOfOfferChange
        }
    }
}
