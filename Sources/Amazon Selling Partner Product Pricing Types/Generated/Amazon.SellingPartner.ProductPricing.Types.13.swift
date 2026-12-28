import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompetitiveSummaryResponseBody: Hashable, Sendable, JSON.Coded {
        public var asin: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("featuredBuyingOptions")
        public var featuredBuyingOptions: [Amazon.SellingPartner.ProductPricing.FeaturedBuyingOption]?
        @Named("lowestPricedOffers")
        public var lowestPricedOffers: [Amazon.SellingPartner.ProductPricing.LowestPricedOffer]?
        @Named("referencePrices")
        public var referencePrices: [Amazon.SellingPartner.ProductPricing.ReferencePrice]?
        @Named("similarItems")
        public var similarItems: [Amazon.SellingPartner.ProductPricing.SimilarItems]?
        public var errors: [Amazon.SellingPartner.ProductPricing.Error]?

        public init(
            asin: String,
            marketplaceId: String,
            featuredBuyingOptions: [Amazon.SellingPartner.ProductPricing.FeaturedBuyingOption]? = nil,
            lowestPricedOffers: [Amazon.SellingPartner.ProductPricing.LowestPricedOffer]? = nil,
            referencePrices: [Amazon.SellingPartner.ProductPricing.ReferencePrice]? = nil,
            similarItems: [Amazon.SellingPartner.ProductPricing.SimilarItems]? = nil,
            errors: [Amazon.SellingPartner.ProductPricing.Error]? = nil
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
