import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Breakdown: Hashable, Sendable, JSON.Coded {
        @Named("breakdownType")
        public var breakdownType: String
        @Named("breakdownAmount")
        public var breakdownAmount: Amazon.SellingPartner.FinancesInvoices.Currency
        public var breakdowns: [Amazon.SellingPartner.FinancesInvoices.Breakdown]?

        public init(breakdownType: String, breakdownAmount: Amazon.SellingPartner.FinancesInvoices.Currency, breakdowns: [Amazon.SellingPartner.FinancesInvoices.Breakdown]? = nil) {
            self.breakdownType = breakdownType
            self.breakdownAmount = breakdownAmount
            self.breakdowns = breakdowns
        }
    }
}
