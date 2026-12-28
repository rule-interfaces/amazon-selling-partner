import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFinancialEventsPayload: Hashable, Sendable, JSON.Coded {
        @Named("NextToken")
        public var nextToken: String?
        @Named("FinancialEvents")
        public var financialEvents: Amazon.SellingPartner.FinancesV0.FinancialEvents?

        public init(nextToken: String? = nil, financialEvents: Amazon.SellingPartner.FinancesV0.FinancialEvents? = nil) {
            self.nextToken = nextToken
            self.financialEvents = financialEvents
        }
    }
}
