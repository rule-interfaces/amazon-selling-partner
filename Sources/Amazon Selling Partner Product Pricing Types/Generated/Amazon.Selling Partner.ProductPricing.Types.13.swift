import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompetitiveSummaryResponseBody: Hashable, Sendable, JSON.Coded {
        public var asin: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("featuredBuyingOptions")
        public var featuredBuyingOptions: [Amazon.`Selling Partner`.ProductPricing.FeaturedBuyingOption]?
        @Named("lowestPricedOffers")
        public var lowestPricedOffers: [Amazon.`Selling Partner`.ProductPricing.LowestPricedOffer]?
        @Named("referencePrices")
        public var referencePrices: [Amazon.`Selling Partner`.ProductPricing.ReferencePrice]?
        @Named("similarItems")
        public var similarItems: [Amazon.`Selling Partner`.ProductPricing.SimilarItems]?
        public var errors: [Amazon.`Selling Partner`.ProductPricing.Error]?

        public init(
            asin: String,
            marketplaceId: String,
            featuredBuyingOptions: [Amazon.`Selling Partner`.ProductPricing.FeaturedBuyingOption]? = nil,
            lowestPricedOffers: [Amazon.`Selling Partner`.ProductPricing.LowestPricedOffer]? = nil,
            referencePrices: [Amazon.`Selling Partner`.ProductPricing.ReferencePrice]? = nil,
            similarItems: [Amazon.`Selling Partner`.ProductPricing.SimilarItems]? = nil,
            errors: [Amazon.`Selling Partner`.ProductPricing.Error]? = nil
        ) {
            self.asin = asin
            self.marketplaceId = marketplaceId
            self.featuredBuyingOptions = featuredBuyingOptions
            self.lowestPricedOffers = lowestPricedOffers
            self.referencePrices = referencePrices
            self.similarItems = similarItems
            self.errors = errors
        }
    }
}
