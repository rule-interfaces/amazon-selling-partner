import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promotion: Hashable, Sendable, JSON.Coded {
        @Named("sellingPartnerFundedBaseDiscount")
        public var sellingPartnerFundedBaseDiscount: Amazon.`Selling Partner`.Replenishment.DiscountFunding?
        @Named("sellingPartnerFundedTieredDiscount")
        public var sellingPartnerFundedTieredDiscount: Amazon.`Selling Partner`.Replenishment.DiscountFunding?
        @Named("amazonFundedBaseDiscount")
        public var amazonFundedBaseDiscount: Amazon.`Selling Partner`.Replenishment.DiscountFunding?
        @Named("amazonFundedTieredDiscount")
        public var amazonFundedTieredDiscount: Amazon.`Selling Partner`.Replenishment.DiscountFunding?

        public init(
            sellingPartnerFundedBaseDiscount: Amazon.`Selling Partner`.Replenishment.DiscountFunding? = nil,
            sellingPartnerFundedTieredDiscount: Amazon.`Selling Partner`.Replenishment.DiscountFunding? = nil,
            amazonFundedBaseDiscount: Amazon.`Selling Partner`.Replenishment.DiscountFunding? = nil,
            amazonFundedTieredDiscount: Amazon.`Selling Partner`.Replenishment.DiscountFunding? = nil
        ) {
            self.sellingPartnerFundedBaseDiscount = sellingPartnerFundedBaseDiscount
            self.sellingPartnerFundedTieredDiscount = sellingPartnerFundedTieredDiscount
            self.amazonFundedBaseDiscount = amazonFundedBaseDiscount
            self.amazonFundedTieredDiscount = amazonFundedTieredDiscount
        }
    }
}
