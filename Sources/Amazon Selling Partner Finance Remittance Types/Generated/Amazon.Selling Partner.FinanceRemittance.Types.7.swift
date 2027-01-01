import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinanceRemittance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Breakdown: Hashable, Sendable, JSON.Coded {
        @Named("breakdownType")
        public var breakdownType: String
        @Named("breakdownAmount")
        public var breakdownAmount: Amazon.`Selling Partner`.FinanceRemittance.Currency

        public init(breakdownType: String, breakdownAmount: Amazon.`Selling Partner`.FinanceRemittance.Currency) {
            self.breakdownType = breakdownType
            self.breakdownAmount = breakdownAmount
        }
    }
}
