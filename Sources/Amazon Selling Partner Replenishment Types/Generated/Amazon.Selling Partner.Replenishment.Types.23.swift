import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferProgramConfigurationPromotions: Hashable, Sendable, JSON.Coded {
        @Named("sellingPartnerFundedBaseDiscount")
        public var sellingPartnerFundedBaseDiscount: Amazon.`Selling Partner`.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding?
        @Named("sellingPartnerFundedTieredDiscount")
        public var sellingPartnerFundedTieredDiscount: Amazon.`Selling Partner`.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding?
        @Named("amazonFundedBaseDiscount")
        public var amazonFundedBaseDiscount: Amazon.`Selling Partner`.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding?
        @Named("amazonFundedTieredDiscount")
        public var amazonFundedTieredDiscount: Amazon.`Selling Partner`.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding?

        public init(
            sellingPartnerFundedBaseDiscount: Amazon.`Selling Partner`.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding? = nil,
            sellingPartnerFundedTieredDiscount: Amazon.`Selling Partner`.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding? = nil,
            amazonFundedBaseDiscount: Amazon.`Selling Partner`.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding? = nil,
            amazonFundedTieredDiscount: Amazon.`Selling Partner`.Replenishment.OfferProgramConfigurationPromotionsDiscountFunding? = nil
        ) {
            self.sellingPartnerFundedBaseDiscount = sellingPartnerFundedBaseDiscount
            self.sellingPartnerFundedTieredDiscount = sellingPartnerFundedTieredDiscount
            self.amazonFundedBaseDiscount = amazonFundedBaseDiscount
            self.amazonFundedTieredDiscount = amazonFundedTieredDiscount
        }
    }
}
