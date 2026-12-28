import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturedOfferExpectedPriceResponseBody: Hashable, Sendable, JSON.Coded {
        @Named("offerIdentifier")
        public var offerIdentifier: Amazon.SellingPartner.ProductPricing.OfferIdentifier?
        @Named("featuredOfferExpectedPriceResults")
        public var featuredOfferExpectedPriceResults: [Amazon.SellingPartner.ProductPricing.FeaturedOfferExpectedPriceResult]?
        public var errors: [Amazon.SellingPartner.ProductPricing.Error]?

        public init(
            offerIdentifier: Amazon.SellingPartner.ProductPricing.OfferIdentifier? = nil,
            featuredOfferExpectedPriceResults: [Amazon.SellingPartner.ProductPricing.FeaturedOfferExpectedPriceResult]? = nil,
            errors: [Amazon.SellingPartner.ProductPricing.Error]? = nil
        ) {
            self.offerIdentifier = offerIdentifier
            self.featuredOfferExpectedPriceResults = featuredOfferExpectedPriceResults
            self.errors = errors
        }
    }
}
