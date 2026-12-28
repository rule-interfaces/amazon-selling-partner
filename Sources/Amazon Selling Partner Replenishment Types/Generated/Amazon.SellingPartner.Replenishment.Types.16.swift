import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promotion: Hashable, Sendable, JSON.Coded {
        @Named("sellingPartnerFundedBaseDiscount")
        public var sellingPartnerFundedBaseDiscount: Amazon.SellingPartner.Replenishment.DiscountFunding?
        @Named("sellingPartnerFundedTieredDiscount")
        public var sellingPartnerFundedTieredDiscount: Amazon.SellingPartner.Replenishment.DiscountFunding?
        @Named("amazonFundedBaseDiscount")
        public var amazonFundedBaseDiscount: Amazon.SellingPartner.Replenishment.DiscountFunding?
        @Named("amazonFundedTieredDiscount")
        public var amazonFundedTieredDiscount: Amazon.SellingPartner.Replenishment.DiscountFunding?

        public init(
            sellingPartnerFundedBaseDiscount: Amazon.SellingPartner.Replenishment.DiscountFunding? = nil,
            sellingPartnerFundedTieredDiscount: Amazon.SellingPartner.Replenishment.DiscountFunding? = nil,
            amazonFundedBaseDiscount: Amazon.SellingPartner.Replenishment.DiscountFunding? = nil,
            amazonFundedTieredDiscount: Amazon.SellingPartner.Replenishment.DiscountFunding? = nil
        ) {
            self.sellingPartnerFundedBaseDiscount = sellingPartnerFundedBaseDiscount
            self.sellingPartnerFundedTieredDiscount = sellingPartnerFundedTieredDiscount
            self.amazonFundedBaseDiscount = amazonFundedBaseDiscount
            self.amazonFundedTieredDiscount = amazonFundedTieredDiscount
        }
    }
}
