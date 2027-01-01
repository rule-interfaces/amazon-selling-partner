public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTransactionsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.Finances.TransactionsPayload?

        public init(payload: Amazon.`Selling Partner`.Finances.TransactionsPayload? = nil) {
            self.payload = payload
        }
    }
}
