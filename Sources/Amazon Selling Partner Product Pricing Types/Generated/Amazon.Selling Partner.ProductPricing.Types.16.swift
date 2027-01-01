import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturedOfferExpectedPriceResult: Hashable, Sendable, JSON.Coded {
        @Named("resultStatus")
        public var resultStatus: String
        @Named("featuredOfferExpectedPrice")
        public var featuredOfferExpectedPrice: Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPrice?
        @Named("competingFeaturedOffer")
        public var competingFeaturedOffer: Amazon.`Selling Partner`.ProductPricing.FeaturedOffer?
        @Named("currentFeaturedOffer")
        public var currentFeaturedOffer: Amazon.`Selling Partner`.ProductPricing.FeaturedOffer?

        public init(
            resultStatus: String,
            featuredOfferExpectedPrice: Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPrice? = nil,
            competingFeaturedOffer: Amazon.`Selling Partner`.ProductPricing.FeaturedOffer? = nil,
            currentFeaturedOffer: Amazon.`Selling Partner`.ProductPricing.FeaturedOffer? = nil
        ) {
            self.resultStatus = resultStatus
            self.featuredOfferExpectedPrice = featuredOfferExpectedPrice
            self.competingFeaturedOffer = competingFeaturedOffer
            self.currentFeaturedOffer = currentFeaturedOffer
        }
    }
}
