import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewedFeeRates: Hashable, Sendable, JSON.Coded {
        @Named("upfrontFee")
        public var upfrontFee: Amazon.SellingPartner.Promotions.UpfrontFee?
        @Named("variableFee")
        public var variableFee: Amazon.SellingPartner.Promotions.VariableFee?

        public init(upfrontFee: Amazon.SellingPartner.Promotions.UpfrontFee? = nil, variableFee: Amazon.SellingPartner.Promotions.VariableFee? = nil) {
            self.upfrontFee = upfrontFee
            self.variableFee = variableFee
        }
    }
}
