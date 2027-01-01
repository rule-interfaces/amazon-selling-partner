import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewedFeeRates: Hashable, Sendable, JSON.Coded {
        @Named("upfrontFee")
        public var upfrontFee: Amazon.`Selling Partner`.Promotions.UpfrontFee?
        @Named("variableFee")
        public var variableFee: Amazon.`Selling Partner`.Promotions.VariableFee?

        public init(upfrontFee: Amazon.`Selling Partner`.Promotions.UpfrontFee? = nil, variableFee: Amazon.`Selling Partner`.Promotions.VariableFee? = nil) {
            self.upfrontFee = upfrontFee
            self.variableFee = variableFee
        }
    }
}
