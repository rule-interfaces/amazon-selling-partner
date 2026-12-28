import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinanceRemittance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Breakdown: Hashable, Sendable, JSON.Coded {
        @Named("breakdownType")
        public var breakdownType: String
        @Named("breakdownAmount")
        public var breakdownAmount: Amazon.SellingPartner.FinanceRemittance.Currency

        public init(breakdownType: String, breakdownAmount: Amazon.SellingPartner.FinanceRemittance.Currency) {
            self.breakdownType = breakdownType
            self.breakdownAmount = breakdownAmount
        }
    }
}
