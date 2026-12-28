import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFinancialEventGroupsPayload: Hashable, Sendable, JSON.Coded {
        @Named("NextToken")
        public var nextToken: String?
        @Named("FinancialEventGroupList")
        public var financialEventGroupList: [Amazon.SellingPartner.FinancesV0.FinancialEventGroup]?

        public init(nextToken: String? = nil, financialEventGroupList: [Amazon.SellingPartner.FinancesV0.FinancialEventGroup]? = nil) {
            self.nextToken = nextToken
            self.financialEventGroupList = financialEventGroupList
        }
    }
}
