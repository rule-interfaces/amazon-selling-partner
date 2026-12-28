import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturedOfferExpectedPriceResult: Hashable, Sendable, JSON.Coded {
        @Named("resultStatus")
        public var resultStatus: String
        @Named("featuredOfferExpectedPrice")
        public var featuredOfferExpectedPrice: Amazon.SellingPartner.ProductPricing.FeaturedOfferExpectedPrice?
        @Named("competingFeaturedOffer")
        public var competingFeaturedOffer: Amazon.SellingPartner.ProductPricing.FeaturedOffer?
        @Named("currentFeaturedOffer")
        public var currentFeaturedOffer: Amazon.SellingPartner.ProductPricing.FeaturedOffer?

        public init(
            resultStatus: String,
            featuredOfferExpectedPrice: Amazon.SellingPartner.ProductPricing.FeaturedOfferExpectedPrice? = nil,
            competingFeaturedOffer: Amazon.SellingPartner.ProductPricing.FeaturedOffer? = nil,
            currentFeaturedOffer: Amazon.SellingPartner.ProductPricing.FeaturedOffer? = nil
        ) {
            self.resultStatus = resultStatus
            self.featuredOfferExpectedPrice = featuredOfferExpectedPrice
            self.competingFeaturedOffer = competingFeaturedOffer
            self.currentFeaturedOffer = currentFeaturedOffer
        }
    }
}
