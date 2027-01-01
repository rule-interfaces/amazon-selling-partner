public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFinancialEventGroupsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.FinancesV0.ListFinancialEventGroupsPayload?
        public var errors: [Amazon.`Selling Partner`.FinancesV0.Error]?

        public init(payload: Amazon.`Selling Partner`.FinancesV0.ListFinancialEventGroupsPayload? = nil, errors: [Amazon.`Selling Partner`.FinancesV0.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
