import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Product: Hashable, Sendable, JSON.Coded {
        @Named("Identifiers")
        public var identifiers: Amazon.`Selling Partner`.ProductPricingV0.IdentifierType
        @Named("AttributeSets")
        public var attributeSets: [JSON]?
        @Named("Relationships")
        public var relationships: [JSON]?
        @Named("CompetitivePricing")
        public var competitivePricing: Amazon.`Selling Partner`.ProductPricingV0.CompetitivePricingType?
        @Named("SalesRankings")
        public var salesRankings: [Amazon.`Selling Partner`.ProductPricingV0.SalesRankType]?
        @Named("Offers")
        public var offers: [Amazon.`Selling Partner`.ProductPricingV0.OfferType]?

        public init(
            identifiers: Amazon.`Selling Partner`.ProductPricingV0.IdentifierType,
            attributeSets: [JSON]? = nil,
            relationships: [JSON]? = nil,
            competitivePricing: Amazon.`Selling Partner`.ProductPricingV0.CompetitivePricingType? = nil,
            salesRankings: [Amazon.`Selling Partner`.ProductPricingV0.SalesRankType]? = nil,
            offers: [Amazon.`Selling Partner`.ProductPricingV0.OfferType]? = nil
        ) {
            self.identifiers = identifiers
            self.attributeSets = attributeSets
            self.relationships = relationships
            self.competitivePricing = competitivePricing
            self.salesRankings = salesRankings
            self.offers = offers
        }
    }
}
