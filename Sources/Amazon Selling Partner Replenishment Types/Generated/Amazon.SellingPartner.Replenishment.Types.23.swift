import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferProgramConfigurationPromotions: Hashable, Sendable, JSON.Coded {
        @Named("sellingPartnerFundedBaseDiscount")
        public var sellingPartnerFundedBaseDiscount: Amazon.SellingPartner.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding?
        @Named("sellingPartnerFundedTieredDiscount")
        public var sellingPartnerFundedTieredDiscount: Amazon.SellingPartner.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding?
        @Named("amazonFundedBaseDiscount")
        public var amazonFundedBaseDiscount: Amazon.SellingPartner.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding?
        @Named("amazonFundedTieredDiscount")
        public var amazonFundedTieredDiscount: Amazon.SellingPartner.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding?

        public init(
            sellingPartnerFundedBaseDiscount: Amazon.SellingPartner.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding? = nil,
            sellingPartnerFundedTieredDiscount: Amazon.SellingPartner.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding? = nil,
            amazonFundedBaseDiscount: Amazon.SellingPartner.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding? = nil,
            amazonFundedTieredDiscount: Amazon.SellingPartner.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding? = nil
        ) {
            self.sellingPartnerFundedBaseDiscount = sellingPartnerFundedBaseDiscount
            self.sellingPartnerFundedTieredDiscount = sellingPartnerFundedTieredDiscount
            self.amazonFundedBaseDiscount = amazonFundedBaseDiscount
            self.amazonFundedTieredDiscount = amazonFundedTieredDiscount
        }
    }
}
