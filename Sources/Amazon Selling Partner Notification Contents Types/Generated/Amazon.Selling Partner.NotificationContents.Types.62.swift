import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingHealthReferencePrice: Hashable, Sendable, JSON.Coded {
        @Named("averageSellingPrice")
        public var averageSellingPrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthAverageSellingPrice?
        @Named("competitivePriceThreshold")
        public var competitivePriceThreshold: Amazon.`Selling Partner`.NotificationContents.PricingHealthCompetitivePriceThreshold?
        @Named("retailOfferPrice")
        public var retailOfferPrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthRetailOfferPrice?
        @Named("msrpPrice")
        public var msrpPrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthMsrpPrice?

        public init(
            averageSellingPrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthAverageSellingPrice? = nil,
            competitivePriceThreshold: Amazon.`Selling Partner`.NotificationContents.PricingHealthCompetitivePriceThreshold? = nil,
            retailOfferPrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthRetailOfferPrice? = nil,
            msrpPrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthMsrpPrice? = nil
        ) {
            self.averageSellingPrice = averageSellingPrice
            self.competitivePriceThreshold = competitivePriceThreshold
            self.retailOfferPrice = retailOfferPrice
            self.msrpPrice = msrpPrice
        }
    }
}
