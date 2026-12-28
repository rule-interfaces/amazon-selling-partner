import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompetitivePricingType: Hashable, Sendable, JSON.Coded {
        @Named("CompetitivePrices")
        public var competitivePrices: [Amazon.SellingPartner.ProductPricingV0.CompetitivePriceType]
        @Named("NumberOfOfferListings")
        public var numberOfOfferListings: [Amazon.SellingPartner.ProductPricingV0.OfferListingCountType]
        @Named("TradeInValue")
        public var tradeInValue: Amazon.SellingPartner.ProductPricingV0.MoneyType?

        public init(
            competitivePrices: [Amazon.SellingPartner.ProductPricingV0.CompetitivePriceType],
            numberOfOfferListings: [Amazon.SellingPartner.ProductPricingV0.OfferListingCountType],
            tradeInValue: Amazon.SellingPartner.ProductPricingV0.MoneyType? = nil
        ) {
            self.competitivePrices = competitivePrices
            self.numberOfOfferListings = numberOfOfferListings
            self.tradeInValue = tradeInValue
        }
    }
}
