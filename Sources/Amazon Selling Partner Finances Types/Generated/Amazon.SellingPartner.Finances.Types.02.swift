import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBalancesResponse: Hashable, Sendable, JSON.Coded {
        public var balances: [Amazon.SellingPartner.Finances.Balance]?
        @Named("nextToken")
        public var nextToken: String?

        public init(balances: [Amazon.SellingPartner.Finances.Balance]? = nil, nextToken: String? = nil) {
            self.balances = balances
            self.nextToken = nextToken
        }
    }
}
