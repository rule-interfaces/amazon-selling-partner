import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeeComponent: Hashable, Sendable, JSON.Coded {
        @Named("FeeType")
        public var feeType: String?
        @Named("FeeAmount")
        public var feeAmount: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(feeType: String? = nil, feeAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil) {
            self.feeType = feeType
            self.feeAmount = feeAmount
        }
    }
}
