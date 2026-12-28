import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludedFeeDetail: Hashable, Sendable, JSON.Coded {
        @Named("FeeType")
        public var feeType: String
        @Named("FeeAmount")
        public var feeAmount: Amazon.SellingPartner.ProductFees.MoneyType
        @Named("FinalFee")
        public var finalFee: Amazon.SellingPartner.ProductFees.MoneyType
        @Named("FeePromotion")
        public var feePromotion: Amazon.SellingPartner.ProductFees.MoneyType?
        @Named("TaxAmount")
        public var taxAmount: Amazon.SellingPartner.ProductFees.MoneyType?

        public init(
            feeType: String,
            feeAmount: Amazon.SellingPartner.ProductFees.MoneyType,
            finalFee: Amazon.SellingPartner.ProductFees.MoneyType,
            feePromotion: Amazon.SellingPartner.ProductFees.MoneyType? = nil,
            taxAmount: Amazon.SellingPartner.ProductFees.MoneyType? = nil
        ) {
            self.feeType = feeType
            self.feeAmount = feeAmount
            self.finalFee = finalFee
            self.feePromotion = feePromotion
            self.taxAmount = taxAmount
        }
    }
}
