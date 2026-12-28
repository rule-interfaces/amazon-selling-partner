import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LowestPricedOffer: Hashable, Sendable, JSON.Coded {
        @Named("lowestPricedOffersInput")
        public var lowestPricedOffersInput: Amazon.SellingPartner.ProductPricing.LowestPricedOffersInput
        public var offers: [Amazon.SellingPartner.ProductPricing.Offer]

        public init(lowestPricedOffersInput: Amazon.SellingPartner.ProductPricing.LowestPricedOffersInput, offers: [Amazon.SellingPartner.ProductPricing.Offer]) {
            self.lowestPricedOffersInput = lowestPricedOffersInput
            self.offers = offers
        }
    }
}
