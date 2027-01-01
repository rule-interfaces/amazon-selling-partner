import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturedOfferExpectedPriceResponseBody: Hashable, Sendable, JSON.Coded {
        @Named("offerIdentifier")
        public var offerIdentifier: Amazon.`Selling Partner`.ProductPricing.OfferIdentifier?
        @Named("featuredOfferExpectedPriceResults")
        public var featuredOfferExpectedPriceResults: [Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceResult]?
        public var errors: [Amazon.`Selling Partner`.ProductPricing.Error]?

        public init(
            offerIdentifier: Amazon.`Selling Partner`.ProductPricing.OfferIdentifier? = nil,
            featuredOfferExpectedPriceResults: [Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceResult]? = nil,
            errors: [Amazon.`Selling Partner`.ProductPricing.Error]? = nil
        ) {
            self.offerIdentifier = offerIdentifier
            self.featuredOfferExpectedPriceResults = featuredOfferExpectedPriceResults
            self.errors = errors
        }
    }
}
