import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturedBuyingOption: Hashable, Sendable, JSON.Coded {
        @Named("buyingOptionType")
        public var buyingOptionType: String
        @Named("segmentedFeaturedOffers")
        public var segmentedFeaturedOffers: [Amazon.`Selling Partner`.ProductPricing.SegmentedFeaturedOffer]

        public init(buyingOptionType: String, segmentedFeaturedOffers: [Amazon.`Selling Partner`.ProductPricing.SegmentedFeaturedOffer]) {
            self.buyingOptionType = buyingOptionType
            self.segmentedFeaturedOffers = segmentedFeaturedOffers
        }
    }
}
