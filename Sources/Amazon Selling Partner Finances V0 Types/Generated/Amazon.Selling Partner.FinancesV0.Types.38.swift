import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChargeComponent: Hashable, Sendable, JSON.Coded {
        @Named("ChargeType")
        public var chargeType: String?
        @Named("ChargeAmount")
        public var chargeAmount: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(chargeType: String? = nil, chargeAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil) {
            self.chargeType = chargeType
            self.chargeAmount = chargeAmount
        }
    }
}
