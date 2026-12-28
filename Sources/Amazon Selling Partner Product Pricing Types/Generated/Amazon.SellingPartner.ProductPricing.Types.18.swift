import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturedBuyingOption: Hashable, Sendable, JSON.Coded {
        @Named("buyingOptionType")
        public var buyingOptionType: String
        @Named("segmentedFeaturedOffers")
        public var segmentedFeaturedOffers: [Amazon.SellingPartner.ProductPricing.SegmentedFeaturedOffer]

        public init(buyingOptionType: String, segmentedFeaturedOffers: [Amazon.SellingPartner.ProductPricing.SegmentedFeaturedOffer]) {
            self.buyingOptionType = buyingOptionType
            self.segmentedFeaturedOffers = segmentedFeaturedOffers
        }
    }
}
