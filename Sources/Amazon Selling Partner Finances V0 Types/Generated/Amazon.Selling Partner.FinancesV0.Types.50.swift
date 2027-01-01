import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChargeRefundTransaction: Hashable, Sendable, JSON.Coded {
        @Named("ChargeAmount")
        public var chargeAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("ChargeType")
        public var chargeType: String?

        public init(chargeAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil, chargeType: String? = nil) {
            self.chargeAmount = chargeAmount
            self.chargeType = chargeType
        }
    }
}
