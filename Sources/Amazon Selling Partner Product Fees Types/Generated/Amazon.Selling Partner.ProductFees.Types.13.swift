import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeeDetail: Hashable, Sendable, JSON.Coded {
        @Named("FeeType")
        public var feeType: String
        @Named("FeeAmount")
        public var feeAmount: Amazon.`Selling Partner`.ProductFees.MoneyType
        @Named("FinalFee")
        public var finalFee: Amazon.`Selling Partner`.ProductFees.MoneyType
        @Named("FeePromotion")
        public var feePromotion: Amazon.`Selling Partner`.ProductFees.MoneyType?
        @Named("TaxAmount")
        public var taxAmount: Amazon.`Selling Partner`.ProductFees.MoneyType?
        @Named("IncludedFeeDetailList")
        public var includedFeeDetailList: [Amazon.`Selling Partner`.ProductFees.IncludedFeeDetail]?

        public init(
            feeType: String,
            feeAmount: Amazon.`Selling Partner`.ProductFees.MoneyType,
            finalFee: Amazon.`Selling Partner`.ProductFees.MoneyType,
            feePromotion: Amazon.`Selling Partner`.ProductFees.MoneyType? = nil,
            taxAmount: Amazon.`Selling Partner`.ProductFees.MoneyType? = nil,
            includedFeeDetailList: [Amazon.`Selling Partner`.ProductFees.IncludedFeeDetail]? = nil
        ) {
            self.feeType = feeType
            self.feeAmount = feeAmount
            self.finalFee = finalFee
            self.feePromotion = feePromotion
            self.taxAmount = taxAmount
            self.includedFeeDetailList = includedFeeDetailList
        }
    }
}
