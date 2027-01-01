import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Breakdown: Hashable, Sendable, JSON.Coded {
        @Named("breakdownType")
        public var breakdownType: String
        @Named("breakdownAmount")
        public var breakdownAmount: Amazon.`Selling Partner`.FinancesInvoices.Currency
        public var breakdowns: [Amazon.`Selling Partner`.FinancesInvoices.Breakdown]?

        public init(breakdownType: String, breakdownAmount: Amazon.`Selling Partner`.FinancesInvoices.Currency, breakdowns: [Amazon.`Selling Partner`.FinancesInvoices.Breakdown]? = nil) {
            self.breakdownType = breakdownType
            self.breakdownAmount = breakdownAmount
            self.breakdowns = breakdowns
        }
    }
}
