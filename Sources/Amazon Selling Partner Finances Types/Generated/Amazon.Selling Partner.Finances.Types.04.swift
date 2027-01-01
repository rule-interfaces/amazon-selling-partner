import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionsPayload: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        public var transactions: [Amazon.`Selling Partner`.Finances.Transaction]?

        public init(nextToken: String? = nil, transactions: [Amazon.`Selling Partner`.Finances.Transaction]? = nil) {
            self.nextToken = nextToken
            self.transactions = transactions
        }
    }
}
