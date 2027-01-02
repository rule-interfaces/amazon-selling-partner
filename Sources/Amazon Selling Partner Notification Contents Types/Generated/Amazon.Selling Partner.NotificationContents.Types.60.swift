import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingHealthBuyBoxPrice: Hashable, Sendable, JSON.Coded {
        public var condition: String
        @Named("landedPrice")
        public var landedPrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthLandedPrice
        @Named("listingPrice")
        public var listingPrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthListingPrice
        public var shipping: Amazon.`Selling Partner`.NotificationContents.PricingHealthShipping
        public var points: Amazon.`Selling Partner`.NotificationContents.PricingHealthPoints?

        public init(
            condition: String,
            landedPrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthLandedPrice,
            listingPrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthListingPrice,
            shipping: Amazon.`Selling Partner`.NotificationContents.PricingHealthShipping,
            points: Amazon.`Selling Partner`.NotificationContents.PricingHealthPoints? = nil
        ) {
            self.condition = condition
            self.landedPrice = landedPrice
            self.listingPrice = listingPrice
            self.shipping = shipping
            self.points = points
        }
    }
}
