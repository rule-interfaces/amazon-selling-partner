import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LowestPricedOffer: Hashable, Sendable, JSON.Coded {
        @Named("lowestPricedOffersInput")
        public var lowestPricedOffersInput: Amazon.`Selling Partner`.ProductPricing.LowestPricedOffersInput
        public var offers: [Amazon.`Selling Partner`.ProductPricing.Offer]

        public init(lowestPricedOffersInput: Amazon.`Selling Partner`.ProductPricing.LowestPricedOffersInput, offers: [Amazon.`Selling Partner`.ProductPricing.Offer]) {
            self.lowestPricedOffersInput = lowestPricedOffersInput
            self.offers = offers
        }
    }
}
