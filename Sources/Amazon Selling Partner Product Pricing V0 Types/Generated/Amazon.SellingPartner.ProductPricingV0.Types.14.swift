public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        @Named("TotalOfferCount")
        public var totalOfferCount: Int32
        @Named("NumberOfOffers")
        public var numberOfOffers: [Amazon.SellingPartner.ProductPricingV0.OfferCountType]?
        @Named("LowestPrices")
        public var lowestPrices: [Amazon.SellingPartner.ProductPricingV0.LowestPriceType]?
        @Named("BuyBoxPrices")
        public var buyBoxPrices: [Amazon.SellingPartner.ProductPricingV0.BuyBoxPriceType]?
        @Named("ListPrice")
        public var listPrice: Amazon.SellingPartner.ProductPricingV0.MoneyType?
        @Named("CompetitivePriceThreshold")
        public var competitivePriceThreshold: Amazon.SellingPartner.ProductPricingV0.MoneyType?
        @Named("SuggestedLowerPricePlusShipping")
        public var suggestedLowerPricePlusShipping: Amazon.SellingPartner.ProductPricingV0.MoneyType?
        @Named("SalesRankings")
        public var salesRankings: [Amazon.SellingPartner.ProductPricingV0.SalesRankType]?
        @Named("BuyBoxEligibleOffers")
        public var buyBoxEligibleOffers: [Amazon.SellingPartner.ProductPricingV0.OfferCountType]?
        @Named("OffersAvailableTime")
        public var offersAvailableTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            totalOfferCount: Int32,
            numberOfOffers: [Amazon.SellingPartner.ProductPricingV0.OfferCountType]? = nil,
            lowestPrices: [Amazon.SellingPartner.ProductPricingV0.LowestPriceType]? = nil,
            buyBoxPrices: [Amazon.SellingPartner.ProductPricingV0.BuyBoxPriceType]? = nil,
            listPrice: Amazon.SellingPartner.ProductPricingV0.MoneyType? = nil,
            competitivePriceThreshold: Amazon.SellingPartner.ProductPricingV0.MoneyType? = nil,
            suggestedLowerPricePlusShipping: Amazon.SellingPartner.ProductPricingV0.MoneyType? = nil,
            salesRankings: [Amazon.SellingPartner.ProductPricingV0.SalesRankType]? = nil,
            buyBoxEligibleOffers: [Amazon.SellingPartner.ProductPricingV0.OfferCountType]? = nil,
            offersAvailableTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.totalOfferCount = totalOfferCount
            self.numberOfOffers = numberOfOffers
            self.lowestPrices = lowestPrices
            self.buyBoxPrices = buyBoxPrices
            self.listPrice = listPrice
            self.competitivePriceThreshold = competitivePriceThreshold
            self.suggestedLowerPricePlusShipping = suggestedLowerPricePlusShipping
            self.salesRankings = salesRankings
            self.buyBoxEligibleOffers = buyBoxEligibleOffers
            self.offersAvailableTime = offersAvailableTime
        }
    }
}
