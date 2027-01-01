import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBalancesResponse: Hashable, Sendable, JSON.Coded {
        public var balances: [Amazon.`Selling Partner`.Finances.Balance]?
        @Named("nextToken")
        public var nextToken: String?

        public init(balances: [Amazon.`Selling Partner`.Finances.Balance]? = nil, nextToken: String? = nil) {
            self.balances = balances
            self.nextToken = nextToken
        }
    }
}
