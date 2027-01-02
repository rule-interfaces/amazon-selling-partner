import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingHealthSummary: Hashable, Sendable, JSON.Coded {
        @Named("numberOfOffers")
        public var numberOfOffers: [Amazon.`Selling Partner`.NotificationContents.PricingHealthOfferCount]
        @Named("buyBoxEligibleOffers")
        public var buyBoxEligibleOffers: [Amazon.`Selling Partner`.NotificationContents.PricingHealthOfferCount]
        @Named("referencePrice")
        public var referencePrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthReferencePrice
        @Named("buyBoxPrices")
        public var buyBoxPrices: [Amazon.`Selling Partner`.NotificationContents.PricingHealthBuyBoxPrice]?
        @Named("salesRankings")
        public var salesRankings: [Amazon.`Selling Partner`.NotificationContents.PricingHealthSalesRank]?

        public init(
            numberOfOffers: [Amazon.`Selling Partner`.NotificationContents.PricingHealthOfferCount],
            buyBoxEligibleOffers: [Amazon.`Selling Partner`.NotificationContents.PricingHealthOfferCount],
            referencePrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthReferencePrice,
            buyBoxPrices: [Amazon.`Selling Partner`.NotificationContents.PricingHealthBuyBoxPrice]? = nil,
            salesRankings: [Amazon.`Selling Partner`.NotificationContents.PricingHealthSalesRank]? = nil
        ) {
            self.numberOfOffers = numberOfOffers
            self.buyBoxEligibleOffers = buyBoxEligibleOffers
            self.referencePrice = referencePrice
            self.buyBoxPrices = buyBoxPrices
            self.salesRankings = salesRankings
        }
    }
}
